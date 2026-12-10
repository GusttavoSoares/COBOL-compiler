#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <ctype.h>
#include "semantic.h"

#define MAX_SYMBOLS 1024
#define MAX_CALLS 1024
#define MAX_COPYBOOKS 64

static char *copybooks[MAX_COPYBOOKS];
static int copybook_count = 0;

static Symbol symtab[MAX_SYMBOLS];
static int sym_count = 0;

static char *paragraph_calls[MAX_CALLS];
static int call_count = 0;

static int semantic_errors = 0;

void sem_register_copybook(const char *name) {
    if (copybook_count < MAX_COPYBOOKS) {
        copybooks[copybook_count++] = strdup(name);
    }
}

static bool is_from_copybook(const char *name) {
    for (int i = 0; i < copybook_count; i++) {
        size_t len = strlen(copybooks[i]);
        if (strncasecmp(name, copybooks[i], len) == 0 && name[len] == '-') {
            return true;
        }
    }
    return false;
}

static char *make_mips_label(const char *name, bool is_label) {
    size_t len = strlen(name);
    char *res = malloc(len + 4);
    if (!res) exit(EXIT_FAILURE);

    size_t j = 0;
    if (is_label || isdigit((unsigned char)name[0])) {
        res[j++] = 'L';
        res[j++] = '_';
    }

    for (size_t i = 0; i < len; i++) {
        if (name[i] == '-') res[j++] = '_';
        else res[j++] = (char)toupper((unsigned char)name[i]);
    }
    res[j] = '\0';
    return res;
}

static void parse_pic(const char *pic, SymbolKind *kind, int *size, int *decimals, bool *is_signed) {
    *kind = SYM_VAR_NUMERIC;
    *size = 0;
    *decimals = 0;
    *is_signed = false;

    bool after_decimal = false;
    size_t len = strlen(pic);

    for (size_t i = 0; i < len; i++) {
        char c = (char)toupper((unsigned char)pic[i]);

        if (c == 'X' || c == 'A') {
            *kind = SYM_VAR_ALPHANUMERIC;
        } else if (c == 'S') {
            *is_signed = true;
            continue;
        } else if (c == 'V' || c == ',') {
            after_decimal = true;
            continue;
        } else if (c == '.') {
            (*size)++;
            continue;
        }

        if (c == '9' || c == 'X' || c == 'A' || c == 'Z') {
            int count = 1;
            if (i + 1 < len && pic[i + 1] == '(') {
                i += 2;
                count = atoi(&pic[i]);
                while (i < len && pic[i] != ')') i++;
            }
            *size += count;
            if (after_decimal) *decimals += count;
        }
    }

    if (*size == 0) *size = 1;
}

static bool is_figurative_or_literal(const char *name) {
    if (!name || name[0] == '\0') return true;
    if (name[0] == '"' || name[0] == '\'') return true;
    if (isdigit((unsigned char)name[0]) || name[0] == '-' || name[0] == '+') return true;
    if (strcasecmp(name, "ZERO") == 0 || strcasecmp(name, "ZEROS") == 0 ||
        strcasecmp(name, "ZEROES") == 0 || strcasecmp(name, "SPACE") == 0 ||
        strcasecmp(name, "SPACES") == 0 || strcasecmp(name, "RETURN-CODE") == 0 ||
        strcasecmp(name, "TRUE") == 0 || strcasecmp(name, "FALSE") == 0 ||
        strcasecmp(name, "LOW-VALUE") == 0 || strcasecmp(name, "LOW-VALUES") == 0 ||
        strcasecmp(name, "HIGH-VALUE") == 0 || strcasecmp(name, "HIGH-VALUES") == 0) {
        return true;
    }
    return false;
}

static void extract_base_name(const char *ref, char *out, size_t out_size) {
    size_t i = 0;
    while (ref[i] != '\0' && ref[i] != '(' && ref[i] != ' ' && i < out_size - 1) {
        out[i] = ref[i];
        i++;
    }
    out[i] = '\0';
}

void sem_init(void) {
    sym_count = 0;
    call_count = 0;
    copybook_count = 0;
    semantic_errors = 0;
}

void sem_free(void) {
    for (int i = 0; i < sym_count; i++) {
        free(symtab[i].name);
        free(symtab[i].mips_label);
    }
    for (int i = 0; i < call_count; i++) {
        free(paragraph_calls[i]);
    }
    for (int i = 0; i < copybook_count; i++) {
        free(copybooks[i]);
    }
    sym_count = 0;
    call_count = 0;
    copybook_count = 0;
}

Symbol *sem_lookup(const char *name) {
    char base[64];
    extract_base_name(name, base, sizeof(base));

    for (int i = 0; i < sym_count; i++) {
        if (strcasecmp(symtab[i].name, base) == 0) {
            return &symtab[i];
        }
    }
    return NULL;
}

static void add_symbol(const char *name, SymbolKind kind, int level, int size, int decimals, bool is_signed, int occurs) {
    if (strcasecmp(name, "FILLER") == 0) return;

    if (sym_count >= MAX_SYMBOLS) {
        fprintf(stderr, "Semantic error: symbol table full.\n");
        exit(EXIT_FAILURE);
    }

    Symbol *existing = sem_lookup(name);
    if (existing != NULL && existing->kind == kind && kind == SYM_PARAGRAPH) {
        fprintf(stderr, "Semantic error: paragraph '%s' redeclared.\n", name);
        semantic_errors++;
        return;
    }

    Symbol *s = &symtab[sym_count++];
    s->name = strdup(name);
    s->mips_label = make_mips_label(name, kind == SYM_PARAGRAPH);
    s->kind = kind;
    s->level = level;
    s->size_bytes = size * (occurs > 0 ? occurs : 1);
    s->decimal_places = decimals;
    s->is_signed = is_signed;
    s->occurs = occurs > 0 ? occurs : 1;
    s->is_defined = true;
}

void sem_declare_file(const char *name) {
    add_symbol(name, SYM_FILE, 0, 0, 0, false, 1);
}

void sem_declare_group(int level, const char *name, int occurs) {
    add_symbol(name, SYM_VAR_GROUP, level, 0, 0, false, occurs);
}

void sem_declare_var(int level, const char *name, const char *pic, int occurs) {
    SymbolKind kind;
    int size, decimals;
    bool is_signed;
    parse_pic(pic, &kind, &size, &decimals, &is_signed);
    add_symbol(name, kind, level, size, decimals, is_signed, occurs);
}

void sem_declare_paragraph(const char *name) {
    add_symbol(name, SYM_PARAGRAPH, 0, 0, 0, false, 1);
}

void sem_declare_screen(const char *name) {
    add_symbol(name, SYM_SCREEN, 1, 0, 0, false, 1);
}

void sem_check_var_exists(const char *name) {
    if (strstr(name, " + ") || strstr(name, " - ")) return;
    if (is_from_copybook(name)) return;
    if (is_figurative_or_literal(name)) return;
    if (strncasecmp(name, "FUNCTION ", 9) == 0) return;

    Symbol *s = sem_lookup(name);
    if (!s) {
        fprintf(stderr, "Semantic error: undeclared variable '%s'.\n", name);
        semantic_errors++;
    }
}

void sem_check_numeric(const char *name) {
    if (strstr(name, " + ") || strstr(name, " - ")) return;
    if (is_from_copybook(name)) return;
    if (is_figurative_or_literal(name)) return;
    if (strncasecmp(name, "FUNCTION ", 9) == 0) return;

    Symbol *s = sem_lookup(name);
    if (!s) {
        fprintf(stderr, "Semantic error: undeclared operand '%s'.\n", name);
        semantic_errors++;
        return;
    }
    if (s->kind != SYM_VAR_NUMERIC) {
        fprintf(stderr, "Semantic error: operand '%s' must be numeric.\n", name);
        semantic_errors++;
    }
}

void sem_check_file_exists(const char *name) {
    Symbol *s = sem_lookup(name);
    if (!s || s->kind != SYM_FILE) {
        fprintf(stderr, "Semantic error: file '%s' not declared in SELECT/FD.\n", name);
        semantic_errors++;
    }
}

void sem_register_paragraph_call(const char *name) {
    if (call_count < MAX_CALLS) {
        paragraph_calls[call_count++] = strdup(name);
    }
}

int sem_finalize(void) {
    for (int i = 0; i < call_count; i++) {
        Symbol *s = sem_lookup(paragraph_calls[i]);
        if (!s || s->kind != SYM_PARAGRAPH) {
            fprintf(stderr, "Semantic error: paragraph/section '%s' not found.\n", paragraph_calls[i]);
            semantic_errors++;
        }
    }
    return semantic_errors;
}

void sem_print_table(void) {
    printf("\n--- SYMBOL TABLE (MIPS) ---\n");
    for (int i = 0; i < sym_count; i++) {
        Symbol *s = &symtab[i];
        printf("%-25s | MIPS: %-25s | Kind: %d | Bytes: %d | Occurs: %d\n",
               s->name, s->mips_label, s->kind, s->size_bytes, s->occurs);
    }
}