/* cg_ref.inc - literal pools, operand references and addresses */

/* ------------------------------------------------------------------ */
/* literal pool (alphanumeric literals, emitted as LT<n>)             */
/* ------------------------------------------------------------------ */

typedef struct {
    char *bytes;
    int len;
} Lit;

static Lit *lits = NULL;
static int lit_count = 0, lit_cap = 0;

static int lit_index(const char *bytes, int len) {
    for (int i = 0; i < lit_count; i++)
        if (lits[i].len == len && memcmp(lits[i].bytes, bytes, (size_t)len) == 0) return i;
    if (lit_count == lit_cap) {
        lit_cap = lit_cap ? lit_cap * 2 : 128;
        lits = realloc(lits, sizeof(Lit) * (size_t)lit_cap);
    }
    lits[lit_count].bytes = malloc((size_t)len + 1);
    memcpy(lits[lit_count].bytes, bytes, (size_t)len);
    lits[lit_count].bytes[len] = '\0';
    lits[lit_count].len = len;
    return lit_count++;
}

/* double constants K<n> */
static double *consts = NULL;
static int const_count = 0, const_cap = 0;

static int const_index(double v) {
    for (int i = 0; i < const_count; i++)
        if (consts[i] == v) return i;
    if (const_count == const_cap) {
        const_cap = const_cap ? const_cap * 2 : 64;
        consts = realloc(consts, sizeof(double) * (size_t)const_cap);
    }
    consts[const_count] = v;
    return const_count++;
}

static void load_const(int freg, double v) {
    T("    l.d $f%d, K%d\n", freg, const_index(v));
}

static double pow10d(int n) {
    double r = 1.0;
    while (n-- > 0) r *= 10.0;
    return r;
}

/* words W<n> (exception flags, GO TO targets, ...) */
static int word_count = 0;
static char **word_init = NULL;
static int word_cap = 0;

static int new_word(const char *init) {
    if (word_count == word_cap) {
        word_cap = word_cap ? word_cap * 2 : 64;
        word_init = realloc(word_init, sizeof(char *) * (size_t)word_cap);
    }
    word_init[word_count] = xstrdup(init ? init : "0");
    return word_count++;
}

/* ------------------------------------------------------------------ */
/* references                                                         */
/* ------------------------------------------------------------------ */

#define REF_MAX_SUBS 8
#define REF_TXT 256

typedef struct {
    int item;
    char subs[REF_MAX_SUBS][REF_TXT];
    int nsubs;
    bool has_rm;
    char rm_start[REF_TXT];
    char rm_len[REF_TXT];       /* "" = up to the end */
} Ref;

/* copy a parenthesized group starting at *p ('(') into out; returns end */
static const char *paren_group(const char *p, char *out, size_t out_size) {
    int depth = 0;
    size_t n = 0;
    char quote = 0;
    for (; *p; p++) {
        char c = *p;
        if (quote) { if (c == quote) quote = 0; }
        else if (c == '"' || c == '\'') quote = c;
        else if (c == '(') { if (depth++ == 0) continue; }
        else if (c == ')') { if (--depth == 0) { p++; break; } }
        if (n < out_size - 1) out[n++] = c;
    }
    out[n] = '\0';
    return p;
}

/* split "a, b" / "a,b" at top level commas */
static int split_top(const char *s, char sep, char out[][REF_TXT], int max) {
    int n = 0, depth = 0;
    size_t k = 0;
    char quote = 0;
    if (max <= 0) return 0;
    out[0][0] = '\0';
    for (const char *p = s; *p; p++) {
        char c = *p;
        if (quote) { if (c == quote) quote = 0; }
        else if (c == '"' || c == '\'') quote = c;
        else if (c == '(') depth++;
        else if (c == ')') depth--;
        else if (c == sep && depth == 0) {
            out[n][k] = '\0';
            if (n + 1 >= max) break;
            n++;
            k = 0;
            continue;
        }
        if (k < REF_TXT - 1) out[n][k++] = c;
    }
    out[n][k] = '\0';
    /* trim */
    for (int i = 0; i <= n; i++) {
        char *t = out[i];
        size_t a = 0;
        while (t[a] == ' ') a++;
        memmove(t, t + a, strlen(t + a) + 1);
        size_t l = strlen(t);
        while (l > 0 && t[l - 1] == ' ') t[--l] = '\0';
    }
    return n + 1;
}

static bool has_top_colon(const char *s) {
    int depth = 0;
    for (; *s; s++) {
        if (*s == '(') depth++;
        else if (*s == ')') depth--;
        else if (*s == ':' && depth == 0) return true;
    }
    return false;
}

static const char *read_word(const char *p, char *out, size_t out_size) {
    size_t n = 0;
    while (*p && *p != ' ' && *p != '(' && *p != ')' && *p != ',') {
        if (n < out_size - 1) out[n++] = *p;
        p++;
    }
    out[n] = '\0';
    return p;
}

static const char *parse_groups(const char *p, Ref *r) {
    while (*p == '(') {
        char grp[REF_TXT * 4];
        p = paren_group(p, grp, sizeof(grp));
        if (has_top_colon(grp)) {
            char parts[2][REF_TXT];
            split_top(grp, ':', parts, 2);
            r->has_rm = true;
            snprintf(r->rm_start, sizeof(r->rm_start), "%s", parts[0]);
            snprintf(r->rm_len, sizeof(r->rm_len), "%s", strchr(grp, ':') ? parts[1] : "");
        } else {
            r->nsubs = split_top(grp, ',', r->subs, REF_MAX_SUBS);
        }
    }
    return p;
}

/* parse "NAME[(subs)][(s:l)] [OF Q ...]" or "#<item>" */
static bool parse_ref(const char *text, Ref *r, bool report) {
    memset(r, 0, sizeof(*r));
    r->item = -1;
    if (!text || !*text) return false;
    if (text[0] == '#') {
        r->item = atoi(text + 1);
        const char *p = strchr(text, '(');
        if (p) parse_groups(p, r);
        return true;
    }
    char name[64];
    char quals[8][64];
    int nq = 0;
    const char *p = read_word(text, name, sizeof(name));
    p = parse_groups(p, r);
    while (*p == ' ') p++;
    while (strncasecmp(p, "OF ", 3) == 0 || strncasecmp(p, "IN ", 3) == 0) {
        p += 3;
        while (*p == ' ') p++;
        if (nq < 8) p = read_word(p, quals[nq++], 64);
        else p = read_word(p, name, sizeof(name));
        p = parse_groups(p, r);
        while (*p == ' ') p++;
    }
    r->item = find_item_qualified(name, quals, nq);
    if (r->item < 0) {
        if (report) cg_error("unknown data item '%s'", text);
        return false;
    }
    return true;
}

/* item index of a reference text, or -1 (no errors reported) */
static int ref_item(const char *text) {
    Ref r;
    if (!text || is_quoted(text) || is_numeric_literal(text) || figurative_byte(text) >= 0) return -1;
    if (strncasecmp(text, "FUNCTION ", 9) == 0) return -1;
    if (!parse_ref(text, &r, false)) return -1;
    return r.item;
}

/* ------------------------------------------------------------------ */
/* locations: address + length of an operand                          */
/* ------------------------------------------------------------------ */

typedef struct {
    bool stack;         /* address and length were pushed (addr at 4($sp), len at 0($sp)) */
    char addr[96];      /* static: "R3+12" */
    int len;
    int item;           /* item, or -1 */
} Loc;

static void emit_int_text(const char *text);

static bool const_int(const char *s, long long *v) {
    if (!is_numeric_literal(s) || strchr(s, '.')) return false;
    *v = atoll(s);
    return true;
}

/* address of an item reference */
static Loc loc_ref(const Ref *r) {
    Loc l;
    memset(&l, 0, sizeof(l));
    l.item = r->item;
    Item *it = &items[r->item];
    int dims[16];
    int nd = item_dims(r->item, dims);
    int len = it->size;
    if (it->cat == CAT_COND) cg_error("condition name %s used as data", it->name);
    if (r->nsubs != nd && r->nsubs != 0) {
        cg_error("%s needs %d subscript(s), got %d", it->name, nd, r->nsubs);
    }
    if (r->nsubs == 0 && nd > 0 && !it->has_occurs) {
        /* element of a table used without subscript: first occurrence */
        cg_warning("%s used without subscript", it->name);
    }

    /* constant offset part */
    long long off = it->offset;
    bool dynamic = it->linkage;
    for (int i = 0; i < r->nsubs && i < nd; i++) {
        long long v;
        if (const_int(r->subs[i], &v)) off += (v - 1) * items[dims[i]].size;
        else dynamic = true;
    }
    long long rs = 1, rl = -1;
    if (r->has_rm) {
        if (!const_int(r->rm_start, &rs)) dynamic = true;
        if (r->rm_len[0] && !const_int(r->rm_len, &rl)) dynamic = true;
    }

    if (!dynamic) {
        off += rs - 1;
        if (r->has_rm) len = rl >= 0 ? (int)rl : len - (int)(rs - 1);
        snprintf(l.addr, sizeof(l.addr), "R%d+%lld", it->storage, off);
        l.len = len;
        return l;
    }

    /* computed at run time */
    l.stack = true;
    if (it->linkage) {
        T("    lw $t0, LP%d\n", it->root);
        long long base = it->offset;
        for (int i = 0; i < r->nsubs && i < nd; i++) {
            long long v;
            if (const_int(r->subs[i], &v)) base += (v - 1) * items[dims[i]].size;
        }
        if (base) T("    addiu $t0, $t0, %lld\n", base);
    } else {
        long long base = it->offset;
        for (int i = 0; i < r->nsubs && i < nd; i++) {
            long long v;
            if (const_int(r->subs[i], &v)) base += (v - 1) * items[dims[i]].size;
        }
        T("    la $t0, R%d+%lld\n", it->storage, base);
    }
    push_reg("$t0");
    for (int i = 0; i < r->nsubs && i < nd; i++) {
        long long v;
        if (const_int(r->subs[i], &v)) continue;
        emit_int_text(r->subs[i]);
        T("    addiu $v0, $v0, -1\n    li $t1, %d\n    mul $v0, $v0, $t1\n", items[dims[i]].size);
        T("    lw $t0, 0($sp)\n    addu $t0, $t0, $v0\n    sw $t0, 0($sp)\n");
    }
    if (r->has_rm) {
        emit_int_text(r->rm_start);
        T("    addiu $v0, $v0, -1\n    lw $t0, 0($sp)\n    addu $t0, $t0, $v0\n    sw $t0, 0($sp)\n");
        if (r->rm_len[0]) {
            emit_int_text(r->rm_len);
        } else {
            emit_int_text(r->rm_start);
            T("    li $t1, %d\n    subu $v0, $t1, $v0\n", len + 1);
        }
        push_reg("$v0");
    } else {
        T("    li $t1, %d\n", len);
        push_reg("$t1");
    }
    return l;
}

/* location of a literal */
static Loc loc_lit_bytes(const char *bytes, int len) {
    Loc l;
    memset(&l, 0, sizeof(l));
    l.item = -1;
    snprintf(l.addr, sizeof(l.addr), "LT%d", lit_index(bytes, len));
    l.len = len;
    return l;
}

static Loc emit_func_alnum(const char *text);
static bool is_alnum_function(const char *text);

/* location of any operand usable as alphanumeric data */
static Loc prepare_loc(const char *text) {
    char buf[1024];
    if (is_quoted(text)) {
        int n = unquote(text, buf, sizeof(buf));
        return loc_lit_bytes(buf, n);
    }
    if (is_numeric_literal(text)) {
        /* numeric literal as alphanumeric: its digits */
        int n = 0;
        for (const char *p = text; *p && n < (int)sizeof(buf) - 1; p++)
            if (isdigit((unsigned char)*p)) buf[n++] = *p;
        return loc_lit_bytes(buf, n);
    }
    int fb = figurative_byte(text);
    if (fb >= 0) {
        buf[0] = (char)fb;
        return loc_lit_bytes(buf, 1);
    }
    if (strncasecmp(text, "FUNCTION ", 9) == 0) {
        if (is_alnum_function(text)) return emit_func_alnum(text);
        /* numeric function as alphanumeric: its integer digits */
        emit_num_text(text);
        T("    mov.d $f12, $f0\n    la $a0, _RT_NUMBUF\n    li $a1, 9\n    li $a2, 0\n");
        call_rt("_nstore");
        Loc l;
        memset(&l, 0, sizeof(l));
        l.item = -1;
        snprintf(l.addr, sizeof(l.addr), "_RT_NUMBUF");
        l.len = 9;
        return l;
    }
    Ref r;
    if (!parse_ref(text, &r, true)) {
        Loc l;
        memset(&l, 0, sizeof(l));
        l.item = -1;
        snprintf(l.addr, sizeof(l.addr), "_RT_NUMBUF");
        l.len = 1;
        return l;
    }
    return loc_ref(&r);
}

/* load a location into address/length registers (pops it if on the stack) */
static void load_loc(const Loc *l, const char *areg, const char *lreg) {
    if (l->stack) {
        if (lreg) T("    lw %s, 0($sp)\n", lreg);
        T("    lw %s, 4($sp)\n    addiu $sp, $sp, 8\n", areg);
    } else {
        T("    la %s, %s\n", areg, l->addr);
        if (lreg) T("    li %s, %d\n", lreg, l->len);
    }
}

/* push the registers as a stack location */
static Loc loc_from_regs(const char *areg, const char *lreg) {
    Loc l;
    memset(&l, 0, sizeof(l));
    l.item = -1;
    l.stack = true;
    T("    addiu $sp, $sp, -8\n    sw %s, 4($sp)\n    sw %s, 0($sp)\n", areg, lreg);
    return l;
}
