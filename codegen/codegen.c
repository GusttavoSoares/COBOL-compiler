/*
 * codegen.c - MIPS (MARS) code generator for the COBOL compiler.
 *
 * The generator is split in several files included here, so the whole
 * compiler still builds from lexer.c, parser.tab.c, semantic.c and codegen.c:
 *   cg_data.inc  - data items, PICTURE analysis, record layout, initial values
 *   cg_ref.inc   - operand references, literals, addresses
 *   cg_expr.inc  - arithmetic expressions, intrinsic functions, conditions
 *   cg_stmt.inc  - procedure division statements
 *   cg_io.inc    - files, SORT, INSPECT, UNSTRING, CALL, screens, output
 *   runtime_mips.h - MIPS runtime routines emitted on demand
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <stdarg.h>
#include <ctype.h>
#include <time.h>
#include "codegen.h"
#include "../semantic/semantic.h"
#include "runtime_mips.h"

/* ------------------------------------------------------------------ */
/* output buffers                                                     */
/* ------------------------------------------------------------------ */

typedef struct {
    char *data;
    size_t len;
    size_t cap;
} CodeBuf;

static CodeBuf text_buf;
static CodeBuf data_buf;

static void cb_init(CodeBuf *b) {
    b->cap = 1 << 16;
    b->len = 0;
    b->data = malloc(b->cap);
    if (!b->data) { fprintf(stderr, "Codegen: out of memory.\n"); exit(EXIT_FAILURE); }
    b->data[0] = '\0';
}

static void cb_free(CodeBuf *b) {
    free(b->data);
    b->data = NULL;
    b->len = b->cap = 0;
}

static void cb_vappendf(CodeBuf *b, const char *fmt, va_list ap) {
    va_list ap2;
    va_copy(ap2, ap);
    int n = vsnprintf(NULL, 0, fmt, ap2);
    va_end(ap2);
    if (n < 0) return;
    if (b->len + (size_t)n + 1 > b->cap) {
        while (b->len + (size_t)n + 1 > b->cap) b->cap *= 2;
        char *p = realloc(b->data, b->cap);
        if (!p) { fprintf(stderr, "Codegen: out of memory.\n"); exit(EXIT_FAILURE); }
        b->data = p;
    }
    vsnprintf(b->data + b->len, b->cap - b->len, fmt, ap);
    b->len += (size_t)n;
}

static void cb_appendf(CodeBuf *b, const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    cb_vappendf(b, fmt, ap);
    va_end(ap);
}

/* text section */
static void T(const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    cb_vappendf(&text_buf, fmt, ap);
    va_end(ap);
}

/* data section */
static void D(const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    cb_vappendf(&data_buf, fmt, ap);
    va_end(ap);
}

/* ------------------------------------------------------------------ */
/* errors, labels, runtime routine usage                              */
/* ------------------------------------------------------------------ */

static int cg_errors = 0;
static int label_seq = 0;

static void cg_error(const char *fmt, ...) {
    va_list ap;
    fprintf(stderr, "Codegen error: ");
    va_start(ap, fmt);
    vfprintf(stderr, fmt, ap);
    va_end(ap);
    fprintf(stderr, "\n");
    cg_errors++;
}

static void cg_warning(const char *fmt, ...) {
    va_list ap;
    fprintf(stderr, "Codegen warning: ");
    va_start(ap, fmt);
    vfprintf(stderr, fmt, ap);
    va_end(ap);
    fprintf(stderr, "\n");
}

static int new_label(void) {
    return ++label_seq;
}

#define MAX_RT 128
static bool rt_used[MAX_RT];

static int rt_index(const char *name) {
    for (int i = 0; rt_routines[i].name; i++)
        if (strcmp(rt_routines[i].name, name) == 0) return i;
    return -1;
}

static void use_rt(const char *name) {
    int i = rt_index(name);
    if (i < 0) {
        cg_error("internal: unknown runtime routine %s", name);
        return;
    }
    if (rt_used[i]) return;
    rt_used[i] = true;
    char deps[256];
    snprintf(deps, sizeof(deps), "%s", rt_routines[i].deps);
    char *save = NULL;
    for (char *d = strtok_r(deps, " ", &save); d; d = strtok_r(NULL, " ", &save))
        use_rt(d);
}

/* call a runtime routine */
static void call_rt(const char *name) {
    use_rt(name);
    T("    jal %s\n", name);
}

/* ------------------------------------------------------------------ */
/* stack helpers (generated code keeps temporaries on $sp)            */
/* ------------------------------------------------------------------ */

static void push_reg(const char *r) {
    T("    addiu $sp, $sp, -4\n    sw %s, 0($sp)\n", r);
}

static void pop_reg(const char *r) {
    T("    lw %s, 0($sp)\n    addiu $sp, $sp, 4\n", r);
}

static void push_f0(void) {
    T("    addiu $sp, $sp, -8\n    swc1 $f0, 0($sp)\n    swc1 $f1, 4($sp)\n");
}

/* pop a double into an even FPU register */
static void pop_d(int freg) {
    T("    lwc1 $f%d, 0($sp)\n    lwc1 $f%d, 4($sp)\n    addiu $sp, $sp, 8\n", freg, freg + 1);
}

/* ------------------------------------------------------------------ */
/* small string helpers                                               */
/* ------------------------------------------------------------------ */

static char *xstrdup(const char *s) {
    if (!s) return NULL;
    char *p = strdup(s);
    if (!p) { fprintf(stderr, "Codegen: out of memory.\n"); exit(EXIT_FAILURE); }
    return p;
}

static bool streq(const char *a, const char *b) {
    return a && b && strcasecmp(a, b) == 0;
}

static bool ends_with_word(const char *s, size_t n, const char *word) {
    size_t w = strlen(word);
    if (n < w) return false;
    if (strncasecmp(s + n - w, word, w) != 0) return false;
    return n == w || s[n - w - 1] == ' ';
}

/* split a space separated list of operands; keeps "A OF B", "X(I + 1)" and
   "FUNCTION F(A, B)" together. Returns the next item (static buffer) or NULL. */
static const char *list_next(const char **cursor) {
    static char item[1024];
    const char *p = *cursor;
    while (*p == ' ' || *p == ',') p++;
    if (!*p) { *cursor = p; return NULL; }

    size_t n = 0;
    for (;;) {
        int depth = 0;
        char quote = 0;
        while (*p) {
            char c = *p;
            if (quote) {
                if (c == quote) quote = 0;
            } else if (c == '"' || c == '\'') {
                quote = c;
            } else if (c == '(') {
                depth++;
            } else if (c == ')') {
                depth--;
            } else if ((c == ' ' || c == ',') && depth == 0) {
                break;
            }
            if (n < sizeof(item) - 1) item[n++] = c;
            p++;
        }
        item[n] = '\0';
        /* FUNCTION NAME(...) and "A OF B" continue after the space */
        const char *q = p;
        while (*q == ' ') q++;
        bool cont = ends_with_word(item, n, "FUNCTION") || ends_with_word(item, n, "OF") ||
                    strncasecmp(q, "OF ", 3) == 0;
        if (!cont || !*q) break;
        if (n < sizeof(item) - 1) item[n++] = ' ';
        p = q;
    }
    *cursor = p;
    return item;
}

/* ------------------------------------------------------------------ */
/* shared declarations                                                */
/* ------------------------------------------------------------------ */

#define SCALE_REAL (-1)

typedef struct Node {
    char op;            /* 0 = leaf, '+', '-', '*', '/', '^' */
    char *text;         /* leaf operand */
    struct Node *l, *r;
} Node;

static Node *node_leaf(const char *text);
static Node *node_bin(char op, Node *l, Node *r);
static void node_free(Node *n);
static Node *parse_expr_text(const char *text);
static int emit_num(Node *n);
static int num_scale(Node *n);
static int emit_num_text(const char *text);
static void emit_store_num(const char *dst, int scale, bool rounded, bool check, int exc_word);
static void emit_move(const char *src, const char *dst, bool all);

#include "cg_data.inc"
#include "cg_ref.inc"
#include "cg_expr.inc"
#include "cg_stmt.inc"
#include "cg_io.inc"
