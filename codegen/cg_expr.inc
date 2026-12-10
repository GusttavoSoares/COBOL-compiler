/* cg_expr.inc - arithmetic expressions, intrinsic functions, numeric stores, conditions */

/* ------------------------------------------------------------------ */
/* expression trees                                                   */
/* ------------------------------------------------------------------ */

static Node *node_leaf(const char *text) {
    Node *n = calloc(1, sizeof(Node));
    n->text = xstrdup(text);
    return n;
}

static Node *node_bin(char op, Node *l, Node *r) {
    Node *n = calloc(1, sizeof(Node));
    n->op = op;
    n->l = l;
    n->r = r;
    return n;
}

static void node_free(Node *n) {
    if (!n) return;
    node_free(n->l);
    node_free(n->r);
    free(n->text);
    free(n);
}

/* text expression parser: "A + B * (C - 1)", "X(I) ** 2", "FUNCTION F(A, B) / 3" */
static Node *px_add(const char **p);

static void px_skip(const char **p) {
    while (**p == ' ') (*p)++;
}

static Node *px_primary(const char **p) {
    px_skip(p);
    const char *s = *p;
    if (*s == '(') {
        (*p)++;
        Node *n = px_add(p);
        px_skip(p);
        if (**p == ')') (*p)++;
        return n;
    }
    char buf[1024];
    size_t k = 0;
    if (*s == '"' || *s == '\'') {
        char q = *s;
        buf[k++] = *s++;
        while (*s) {
            if (*s == q && s[1] == q) { buf[k++] = *s++; buf[k++] = *s++; continue; }
            if (*s == q) { buf[k++] = *s++; break; }
            if (k < sizeof(buf) - 2) buf[k++] = *s;
            s++;
        }
        buf[k] = '\0';
        *p = s;
        return node_leaf(buf);
    }
    if ((*s == '-' || *s == '+') && (isdigit((unsigned char)s[1]) || s[1] == '.')) {
        buf[k++] = *s++;
    }
    bool is_func = strncasecmp(s, "FUNCTION ", 9) == 0;
    if (is_func) {
        memcpy(buf + k, s, 9);
        k += 9;
        s += 9;
    }
    /* a word with its parenthesized suffixes, then OF qualifiers */
    for (;;) {
        while (*s && *s != ' ' && *s != '(' && *s != ')') {
            if (k < sizeof(buf) - 1) buf[k++] = *s;
            s++;
        }
        while (*s == '(') {
            int depth = 0;
            char quote = 0;
            do {
                char c = *s;
                if (quote) { if (c == quote) quote = 0; }
                else if (c == '"' || c == '\'') quote = c;
                else if (c == '(') depth++;
                else if (c == ')') depth--;
                if (k < sizeof(buf) - 1) buf[k++] = c;
                s++;
            } while (*s && depth > 0);
        }
        const char *q = s;
        while (*q == ' ') q++;
        if (strncasecmp(q, "OF ", 3) == 0 || strncasecmp(q, "IN ", 3) == 0) {
            if (k < sizeof(buf) - 4) { memcpy(buf + k, " OF ", 4); k += 4; }
            s = q + 3;
            while (*s == ' ') s++;
            continue;
        }
        break;
    }
    buf[k] = '\0';
    *p = s;
    return node_leaf(buf);
}

/* binary operator at *p? (operators are surrounded by spaces) */
static char px_op(const char **p) {
    const char *s = *p;
    while (*s == ' ') s++;
    char op = 0;
    int len = 1;
    if (s[0] == '*' && s[1] == '*') { op = '^'; len = 2; }
    else if (*s == '+' || *s == '-' || *s == '*' || *s == '/') op = *s;
    else return 0;
    if (s[len] != ' ' && s[len] != '(' && s[len] != '\0') return 0;
    *p = s + len;
    return op;
}

static Node *px_pow(const char **p) {
    Node *l = px_primary(p);
    const char *save = *p;
    char op = px_op(p);
    if (op == '^') return node_bin('^', l, px_pow(p));
    *p = save;
    return l;
}

static Node *px_mul(const char **p) {
    Node *l = px_pow(p);
    for (;;) {
        const char *save = *p;
        char op = px_op(p);
        if (op != '*' && op != '/') { *p = save; return l; }
        l = node_bin(op, l, px_pow(p));
    }
}

static Node *px_add(const char **p) {
    Node *l = px_mul(p);
    for (;;) {
        const char *save = *p;
        char op = px_op(p);
        if (op != '+' && op != '-') { *p = save; return l; }
        l = node_bin(op, l, px_mul(p));
    }
}

static Node *parse_expr_text(const char *text) {
    const char *p = text;
    return px_add(&p);
}

/* is the text an arithmetic expression (not a single operand)? */
static bool is_expression(const char *text) {
    Node *n = parse_expr_text(text);
    bool e = n->op != 0;
    node_free(n);
    return e;
}

/* ------------------------------------------------------------------ */
/* intrinsic functions                                                */
/* ------------------------------------------------------------------ */

#define FN_MAX_ARGS 32

typedef struct {
    char name[64];
    char args[FN_MAX_ARGS][REF_TXT];
    int nargs;
} FuncCall;

static bool parse_function(const char *text, FuncCall *f) {
    memset(f, 0, sizeof(*f));
    if (strncasecmp(text, "FUNCTION ", 9) != 0) return false;
    const char *p = text + 9;
    while (*p == ' ') p++;
    size_t k = 0;
    while (*p && *p != '(' && *p != ' ' && k < sizeof(f->name) - 1) f->name[k++] = (char)toupper((unsigned char)*p++);
    f->name[k] = '\0';
    while (*p == ' ') p++;
    if (*p == '(') {
        char inner[REF_TXT * 8];
        paren_group(p, inner, sizeof(inner));
        if (inner[0]) f->nargs = split_top(inner, ',', f->args, FN_MAX_ARGS);
    }
    return true;
}

static bool is_alnum_function(const char *text) {
    FuncCall f;
    if (!parse_function(text, &f)) return false;
    return streq(f.name, "UPPER-CASE") || streq(f.name, "LOWER-CASE") || streq(f.name, "REVERSE") ||
           streq(f.name, "TRIM") || streq(f.name, "CURRENT-DATE") || streq(f.name, "CHAR");
}

static bool is_integer_function(const char *name) {
    return streq(name, "ORD") || streq(name, "MOD") || streq(name, "REM") || streq(name, "INTEGER") ||
           streq(name, "INTEGER-PART") || streq(name, "INTEGER-OF-DATE") || streq(name, "ORD-MAX") ||
           streq(name, "ORD-MIN");
}

static int fn_buf_next = 0;
#define FN_BUFS 8
#define FN_BUF_SIZE 1024

/* alphanumeric function: result as a stack location */
static Loc emit_func_alnum(const char *text) {
    FuncCall f;
    parse_function(text, &f);
    if (streq(f.name, "TRIM")) {
        if (f.nargs < 1) { cg_error("FUNCTION TRIM needs an argument"); return loc_lit_bytes(" ", 1); }
        Loc a = prepare_loc(f.args[0]);
        load_loc(&a, "$a0", "$a1");
        call_rt("_fn_trim");
        return loc_from_regs("$v0", "$v1");
    }
    if (streq(f.name, "CURRENT-DATE")) {
        T("    li $a0, 7\n");
        call_rt("_dtfmt");
        return loc_from_regs("$v0", "$v1");
    }
    if (streq(f.name, "CHAR")) {
        emit_int_text(f.nargs ? f.args[0] : "1");
        int b = fn_buf_next++ % FN_BUFS;
        T("    addiu $v0, $v0, -1\n    sb $v0, _FB%d\n    la $t0, _FB%d\n    li $t1, 1\n", b, b);
        return loc_from_regs("$t0", "$t1");
    }
    const char *rt = streq(f.name, "UPPER-CASE") ? "_fn_upper" :
                     streq(f.name, "LOWER-CASE") ? "_fn_lower" : "_fn_reverse";
    if (f.nargs < 1) { cg_error("FUNCTION %s needs an argument", f.name); return loc_lit_bytes(" ", 1); }
    int b = fn_buf_next++ % FN_BUFS;
    Loc a = prepare_loc(f.args[0]);
    load_loc(&a, "$a2", "$a3");
    int lc = new_label();
    T("    ble $a3, %d, _L%d\n    li $a3, %d\n_L%d:\n", FN_BUF_SIZE, lc, FN_BUF_SIZE, lc);
    T("    la $a0, _FB%d\n    move $a1, $a3\n", b);
    push_reg("$a3");
    call_rt("_amove");
    T("    la $a0, _FB%d\n    lw $a1, 0($sp)\n", b);
    call_rt(rt);
    T("    la $t0, _FB%d\n", b);
    pop_reg("$t1");
    return loc_from_regs("$t0", "$t1");
}

/* static scale of a function result */
static int func_scale(const FuncCall *f) {
    if (is_integer_function(f->name) && !streq(f->name, "MOD") && !streq(f->name, "REM")) return 0;
    if (streq(f->name, "LENGTH")) return 0;
    if (streq(f->name, "RANDOM") || streq(f->name, "SQRT")) return SCALE_REAL;
    int s = 0;
    for (int i = 0; i < f->nargs; i++) {
        Node *n = parse_expr_text(f->args[i]);
        int a = num_scale(n);
        node_free(n);
        if (a == SCALE_REAL) return SCALE_REAL;
        if (a > s) s = a;
    }
    return s;
}

/* convert $fN from scale s to scale t (t >= s) or to a real (t = SCALE_REAL) */
static void adjust_scale(int freg, int s, int t) {
    if (s == t) return;
    if (t == SCALE_REAL) {
        if (s > 0) {
            load_const(16, pow10d(s));
            T("    div.d $f%d, $f%d, $f16\n", freg, freg);
        }
        return;
    }
    if (t > s) {
        load_const(16, pow10d(t - s));
        T("    mul.d $f%d, $f%d, $f16\n", freg, freg);
    }
}

/* truncate $f0 (scale s) to an integer in $v0 */
static void f0_to_int(int s) {
    if (s > 0) {
        load_const(16, pow10d(s));
        T("    div.d $f0, $f0, $f16\n");
    }
    T("    mov.d $f12, $f0\n");
    call_rt("_dtrunc");
    T("    cvt.w.d $f0, $f0\n    mfc1 $v0, $f0\n");
}

static int emit_func_num(const char *text) {
    FuncCall f;
    parse_function(text, &f);
    const char *nm = f.name;

    if (streq(nm, "LENGTH")) {
        if (f.nargs < 1) { cg_error("FUNCTION LENGTH needs an argument"); load_const(0, 0); return 0; }
        Loc a = prepare_loc(f.args[0]);
        if (!a.stack) {
            load_const(0, (double)a.len);
        } else {
            load_loc(&a, "$t0", "$t1");
            T("    mtc1 $t1, $f0\n    cvt.d.w $f0, $f0\n");
        }
        return 0;
    }
    if (streq(nm, "ORD")) {
        Loc a = prepare_loc(f.nargs ? f.args[0] : "SPACE");
        load_loc(&a, "$t0", NULL);
        T("    lbu $t1, 0($t0)\n    addiu $t1, $t1, 1\n    mtc1 $t1, $f0\n    cvt.d.w $f0, $f0\n");
        return 0;
    }
    if (streq(nm, "RANDOM")) {
        if (f.nargs > 0) {
            emit_int_text(f.args[0]);
            T("    move $a1, $v0\n    li $a0, 0\n    li $v0, 40\n    syscall\n");
        }
        T("    li $a0, 0\n    li $v0, 44\n    syscall\n    cvt.d.s $f0, $f0\n");
        return SCALE_REAL;
    }
    if (streq(nm, "INTEGER-OF-DATE")) {
        emit_int_text(f.nargs ? f.args[0] : "0");
        T("    move $a0, $v0\n");
        call_rt("_iod");
        T("    mtc1 $v0, $f0\n    cvt.d.w $f0, $f0\n");
        return 0;
    }
    if (streq(nm, "INTEGER") || streq(nm, "INTEGER-PART")) {
        int s = emit_num_text(f.nargs ? f.args[0] : "0");
        if (s != 0) adjust_scale(0, s, SCALE_REAL);
        T("    mov.d $f12, $f0\n");
        call_rt(streq(nm, "INTEGER") ? "_dfloor" : "_dtrunc");
        return 0;
    }
    if (streq(nm, "ABS")) {
        int s = emit_num_text(f.nargs ? f.args[0] : "0");
        T("    abs.d $f0, $f0\n");
        return s;
    }
    if (streq(nm, "SQRT")) {
        int s = emit_num_text(f.nargs ? f.args[0] : "0");
        adjust_scale(0, s, SCALE_REAL);
        T("    sqrt.d $f0, $f0\n");
        return SCALE_REAL;
    }
    if (streq(nm, "MOD") || streq(nm, "REM")) {
        if (f.nargs < 2) { cg_error("FUNCTION %s needs two arguments", nm); load_const(0, 0); return 0; }
        int t = func_scale(&f);
        int s1 = emit_num_text(f.args[0]);
        adjust_scale(0, s1, t);
        push_f0();
        int s2 = emit_num_text(f.args[1]);
        adjust_scale(0, s2, t);
        T("    mov.d $f14, $f0\n");
        pop_d(12);
        T("    li $a0, %d\n", streq(nm, "MOD") ? 1 : 0);
        call_rt("_dmod");
        return t;
    }
    if (streq(nm, "MAX") || streq(nm, "MIN")) {
        if (f.nargs < 1) { cg_error("FUNCTION %s needs arguments", nm); load_const(0, 0); return 0; }
        int t = func_scale(&f);
        for (int i = 0; i < f.nargs; i++) {
            int s = emit_num_text(f.args[i]);
            adjust_scale(0, s, t);
            if (i == 0) { push_f0(); continue; }
            pop_d(12);
            int l = new_label();
            if (streq(nm, "MAX")) T("    c.lt.d $f0, $f12\n");
            else T("    c.lt.d $f12, $f0\n");
            T("    bc1f _L%d\n    mov.d $f0, $f12\n_L%d:\n", l, l);
            push_f0();
        }
        pop_d(0);
        return t;
    }
    if (is_alnum_function(text)) {
        /* numeric value of an alphanumeric function result */
        Loc a = emit_func_alnum(text);
        load_loc(&a, "$a0", "$a1");
        call_rt("_nload");
        return 0;
    }
    cg_error("unsupported intrinsic function %s", nm);
    load_const(0, 0);
    return 0;
}

/* ------------------------------------------------------------------ */
/* numeric evaluation                                                 */
/* ------------------------------------------------------------------ */

/* static scale of a leaf operand */
static int leaf_scale(const char *text) {
    if (is_numeric_literal(text)) {
        long long m;
        int sc;
        parse_numlit(text, &m, &sc);
        return sc;
    }
    if (strncasecmp(text, "FUNCTION ", 9) == 0) {
        FuncCall f;
        parse_function(text, &f);
        if (is_alnum_function(text)) return 0;
        return func_scale(&f);
    }
    int i = ref_item(text);
    if (i >= 0 && (items[i].cat == CAT_NUM || items[i].cat == CAT_NEDIT)) return items[i].scale;
    return 0;
}

static int num_scale(Node *n) {
    if (!n->op) return leaf_scale(n->text);
    int a = num_scale(n->l), b = num_scale(n->r);
    switch (n->op) {
    case '+': case '-':
        if (a == SCALE_REAL || b == SCALE_REAL) return SCALE_REAL;
        return a > b ? a : b;
    case '*':
        if (a == SCALE_REAL || b == SCALE_REAL || a + b > 17) return SCALE_REAL;
        return a + b;
    case '^':
        return (a == 0 && b == 0) ? 0 : SCALE_REAL;
    default:
        return SCALE_REAL;
    }
}

static int emit_num_leaf(const char *text) {
    if (is_numeric_literal(text)) {
        long long m;
        int sc;
        parse_numlit(text, &m, &sc);
        load_const(0, (double)m);
        return sc;
    }
    if (is_quoted(text)) {
        char buf[1024];
        long long m;
        int sc;
        int n = unquote(text, buf, sizeof(buf));
        aparse_c(buf, n, decimal_comma() ? ',' : '.', &m, &sc);
        load_const(0, (double)m);
        return sc;
    }
    if (figurative_byte(text) >= 0) {
        load_const(0, 0);
        return 0;
    }
    if (strncasecmp(text, "FUNCTION ", 9) == 0) return emit_func_num(text);
    if (text[0] == '\x01') {
        /* integer value saved in _RT_TMPI */
        T("    lw $t0, _RT_TMPI\n    mtc1 $t0, $f0\n    cvt.d.w $f0, $f0\n");
        return 0;
    }
    Ref r;
    if (!parse_ref(text, &r, true)) {
        load_const(0, 0);
        return 0;
    }
    Item *it = &items[r.item];
    Loc l = loc_ref(&r);
    load_loc(&l, "$a0", "$a1");
    if (it->cat == CAT_NEDIT && !r.has_rm) {
        T("    li $a2, %d\n    li $a3, 0\n", it->scale);
        call_rt("_aparses");
        return it->scale;
    }
    call_rt("_nload");
    return (it->cat == CAT_NUM && !r.has_rm) ? it->scale : 0;
}

static int emit_num(Node *n) {
    if (!n->op) return emit_num_leaf(n->text);
    int target = num_scale(n);
    int sl = emit_num(n->l);
    push_f0();
    int sr = emit_num(n->r);
    T("    mov.d $f14, $f0\n");
    pop_d(12);
    switch (n->op) {
    case '+':
    case '-':
        adjust_scale(12, sl, target);
        adjust_scale(14, sr, target);
        T("    %s $f0, $f12, $f14\n", n->op == '+' ? "add.d" : "sub.d");
        return target;
    case '*':
        if (target == SCALE_REAL) {
            adjust_scale(12, sl, SCALE_REAL);
            adjust_scale(14, sr, SCALE_REAL);
        }
        T("    mul.d $f0, $f12, $f14\n");
        return target;
    case '/': {
        adjust_scale(12, sl, SCALE_REAL);
        adjust_scale(14, sr, SCALE_REAL);
        int ok = new_label(), done = new_label();
        load_const(16, 0);
        T("    c.eq.d $f14, $f16\n    bc1f _L%d\n", ok);
        T("    li $t0, 1\n    sw $t0, _RT_DIVZ\n    mov.d $f0, $f16\n    j _L%d\n", done);
        T("_L%d:\n    div.d $f0, $f12, $f14\n_L%d:\n", ok, done);
        return SCALE_REAL;
    }
    case '^':
        if (target == SCALE_REAL) {
            adjust_scale(12, sl, SCALE_REAL);
            adjust_scale(14, sr, SCALE_REAL);
        }
        call_rt("_dpow");
        return target;
    }
    return target;
}

static int emit_num_text(const char *text) {
    Node *n = parse_expr_text(text);
    int s = emit_num(n);
    node_free(n);
    return s;
}

/* integer value of an operand/expression in $v0 */
static void emit_int_text(const char *text) {
    long long v;
    if (const_int(text, &v)) {
        T("    li $v0, %lld\n", v);
        return;
    }
    Node *n = parse_expr_text(text);
    if (!n->op) {
        int i = ref_item(n->text);
        Ref r;
        if (i >= 0 && items[i].cat == CAT_NUM && items[i].scale == 0 && parse_ref(n->text, &r, false) &&
            !r.has_rm) {
            Loc l = loc_ref(&r);
            load_loc(&l, "$a0", "$a1");
            call_rt("_nloadi");
            node_free(n);
            return;
        }
    }
    int s = emit_num(n);
    node_free(n);
    f0_to_int(s == SCALE_REAL ? 0 : s);
}

/* ------------------------------------------------------------------ */
/* numeric stores                                                     */
/* ------------------------------------------------------------------ */

static int scales_word(int src_scale, int dst_scale) {
    return (src_scale == SCALE_REAL ? 0 : src_scale + 1) | (dst_scale << 8);
}

/* store $f0 (scale) into a numeric / edited / alphanumeric item */
static void emit_store_num(const char *dst, int scale, bool rounded, bool check, int exc_word) {
    Ref r;
    if (!parse_ref(dst, &r, true)) return;
    Item *it = &items[r.item];
    push_f0();
    Loc l = loc_ref(&r);
    load_loc(&l, "$a0", "$a1");
    pop_d(12);
    if (it->cat == CAT_NUM && !r.has_rm) {
        T("    li $a1, %d\n    li $a2, %d\n    li $a3, %d\n", it->digits,
          (it->sign ? 1 : 0) | (check ? 2 : 0) | (rounded ? 4 : 0), scales_word(scale, it->scale));
        call_rt("_nmove");
        T("    sw $zero, _RT_DIVZ\n");
    } else if (it->cat == CAT_NEDIT && !r.has_rm) {
        T("    la $a1, E%d\n    li $a2, %d\n    li $a3, %d\n", r.item, rounded ? 4 : 0, scales_word(scale, it->scale));
        call_rt("_nedmove");
        T("    sw $zero, _RT_DIVZ\n");
    } else {
        /* numeric value into alphanumeric data: its integer digits, unsigned */
        push_reg("$a0");
        push_reg("$a1");
        T("    la $a0, _RT_NUMBUF\n    li $a1, 18\n    li $a2, 0\n    li $a3, %d\n", scales_word(scale, 0));
        call_rt("_nmove");
        pop_reg("$a1");
        pop_reg("$a0");
        /* strip leading zeros like an integer MOVE would keep them: GnuCOBOL keeps
           the sending item's digits; without a sending picture use all 18 */
        T("    la $a2, _RT_NUMBUF\n    li $a3, 18\n");
        call_rt("_amove");
        T("    li $v0, 0\n");
    }
    if (check && exc_word >= 0) {
        T("    lw $t0, W%d\n    or $t0, $t0, $v0\n    sw $t0, W%d\n", exc_word, exc_word);
    }
}

/* ------------------------------------------------------------------ */
/* operand classification                                             */
/* ------------------------------------------------------------------ */

enum { OK_NUMVAL, OK_ALNUM, OK_FIG };

/* how an operand takes part in a comparison / move */
static int operand_kind(const char *text) {
    if (figurative_byte(text) >= 0) return OK_FIG;
    if (is_quoted(text)) return OK_ALNUM;
    if (is_numeric_literal(text)) return OK_NUMVAL;
    if (strncasecmp(text, "FUNCTION ", 9) == 0) return is_alnum_function(text) ? OK_ALNUM : OK_NUMVAL;
    if (is_expression(text)) return OK_NUMVAL;
    Ref r;
    if (!parse_ref(text, &r, false)) return OK_ALNUM;
    if (items[r.item].cat == CAT_NUM && !r.has_rm) return OK_NUMVAL;
    return OK_ALNUM;
}

/* ------------------------------------------------------------------ */
/* comparisons and conditions                                         */
/* ------------------------------------------------------------------ */

/* compare a with b: $v0 = -1 / 0 / 1 */
static void emit_compare(const char *a, const char *b) {
    int ka = operand_kind(a), kb = operand_kind(b);

    if ((ka == OK_NUMVAL && kb == OK_NUMVAL) ||
        (ka == OK_NUMVAL && kb == OK_FIG && is_zero_fig(b)) ||
        (kb == OK_NUMVAL && ka == OK_FIG && is_zero_fig(a))) {
        Node *na = parse_expr_text(a), *nb = parse_expr_text(b);
        int ta = num_scale(na), tb = num_scale(nb);
        int t = (ta == SCALE_REAL || tb == SCALE_REAL) ? SCALE_REAL : (ta > tb ? ta : tb);
        int sa = emit_num(na);
        adjust_scale(0, sa, t);
        push_f0();
        int sb = emit_num(nb);
        adjust_scale(0, sb, t);
        T("    mov.d $f14, $f0\n");
        pop_d(12);
        T("    li $a0, %d\n", t == SCALE_REAL ? 1 : 0);
        call_rt("_dcmp");
        node_free(na);
        node_free(nb);
        return;
    }

    if (ka == OK_FIG || kb == OK_FIG) {
        const char *other = ka == OK_FIG ? b : a;
        const char *fig = ka == OK_FIG ? a : b;
        char byte = (char)figurative_byte(fig);
        Loc o = prepare_loc(other);
        load_loc(&o, "$a0", "$a1");
        Loc p = loc_lit_bytes(&byte, 1);
        T("    la $a2, %s\n    li $a3, 1\n", p.addr);
        call_rt("_acmpp");
        if (ka == OK_FIG) T("    subu $v0, $zero, $v0\n");
        return;
    }

    Loc la = prepare_loc(a);
    Loc lb = prepare_loc(b);
    load_loc(&lb, "$a2", "$a3");
    load_loc(&la, "$a0", "$a1");
    call_rt("_acmp");
}

/* last comparison, for abbreviated conditions (A = 1 OR 2) */
static char last_cmp_lhs[REF_TXT * 2] = "";
static char last_cmp_op[4] = "";

static void cond_reset(void) {
    last_cmp_lhs[0] = '\0';
    last_cmp_op[0] = '\0';
}

/* $v0 (-1/0/1) -> 0/1 pushed for operator op */
static void push_cmp_result(const char *op) {
    int l = new_label();
    T("    li $t0, 1\n");
    if (strcmp(op, "==") == 0) T("    beqz $v0, _L%d\n", l);
    else if (strcmp(op, "!=") == 0) T("    bnez $v0, _L%d\n", l);
    else if (strcmp(op, "<") == 0) T("    bltz $v0, _L%d\n", l);
    else if (strcmp(op, ">") == 0) T("    bgtz $v0, _L%d\n", l);
    else if (strcmp(op, "<=") == 0) T("    blez $v0, _L%d\n", l);
    else T("    bgez $v0, _L%d\n", l);
    T("    li $t0, 0\n_L%d:\n", l);
    push_reg("$t0");
}

void cg_cond_cmp(const char *lhs, const char *op, const char *rhs) {
    emit_compare(lhs, rhs);
    push_cmp_result(op);
    snprintf(last_cmp_lhs, sizeof(last_cmp_lhs), "%s", lhs);
    snprintf(last_cmp_op, sizeof(last_cmp_op), "%s", op);
}

void cg_cond_logic(const char *op) {
    pop_reg("$t1");
    pop_reg("$t0");
    T("    %s $t0, $t0, $t1\n", strcmp(op, "AND") == 0 ? "and" : "or");
    push_reg("$t0");
}

void cg_cond_not(void) {
    T("    lw $t0, 0($sp)\n    xori $t0, $t0, 1\n    sw $t0, 0($sp)\n");
}

void cg_cond_or_value(const char *val, bool negated) {
    if (!last_cmp_lhs[0]) {
        cg_error("abbreviated condition without a subject (%s)", val);
        return;
    }
    char lhs[sizeof(last_cmp_lhs)], op[4];
    strcpy(lhs, last_cmp_lhs);
    strcpy(op, last_cmp_op);
    cg_cond_cmp(lhs, op, val);
    if (negated) cg_cond_not();
    cg_cond_logic("OR");
}

void cg_cond_and_value(const char *val, bool negated) {
    if (!last_cmp_lhs[0]) {
        cg_error("abbreviated condition without a subject (%s)", val);
        return;
    }
    char lhs[sizeof(last_cmp_lhs)], op[4];
    strcpy(lhs, last_cmp_lhs);
    strcpy(op, last_cmp_op);
    cg_cond_cmp(lhs, op, val);
    if (negated) cg_cond_not();
    cg_cond_logic("AND");
}

/* class test NUMERIC */
static void emit_is_numeric(const char *val) {
    int i = ref_item(val);
    Loc l = prepare_loc(val);
    load_loc(&l, "$a0", "$a1");
    T("    li $a2, %d\n", (i >= 0 && items[i].cat == CAT_NUM && items[i].sign) ? 1 : 0);
    call_rt("_isnum");
}

void cg_cond_is_numeric(const char *val, bool negated) {
    emit_is_numeric(val);
    if (negated) T("    xori $v0, $v0, 1\n");
    push_reg("$v0");
}

/* reference text of an item (for generated MOVEs/compares) */
static void item_ref_text(int item, char *out, size_t out_size) {
    snprintf(out, out_size, "#%d", item);
}

/* condition-name test: pushes 0/1 */
static void emit_cond_name(const char *ref) {
    Ref r;
    if (!parse_ref(ref, &r, true)) {
        T("    li $t0, 0\n");
        push_reg("$t0");
        return;
    }
    Item *c = &items[r.item];
    /* the conditional variable, with the same subscripts */
    char var[REF_TXT * 4];
    int n = snprintf(var, sizeof(var), "#%d", c->parent);
    if (r.nsubs > 0) {
        n += snprintf(var + n, sizeof(var) - (size_t)n, "(");
        for (int i = 0; i < r.nsubs; i++)
            n += snprintf(var + n, sizeof(var) - (size_t)n, "%s%s", i ? ", " : "", r.subs[i]);
        snprintf(var + n, sizeof(var) - (size_t)n, ")");
    }
    for (int v = 0; v < c->nvalues; v++) {
        if (c->thru[v]) {
            emit_compare(var, c->values[v]);
            push_cmp_result(">=");
            emit_compare(var, c->thru[v]);
            push_cmp_result("<=");
            cg_cond_logic("AND");
        } else {
            emit_compare(var, c->values[v]);
            push_cmp_result("==");
        }
        if (v > 0) cg_cond_logic("OR");
    }
    if (c->nvalues == 0) {
        T("    li $t0, 0\n");
        push_reg("$t0");
    }
}

void cg_cond_name(const char *ref, bool negated) {
    int i = ref_item(ref);
    if (i >= 0 && items[i].cat == CAT_COND) {
        emit_cond_name(ref);
    } else if (last_cmp_lhs[0]) {
        /* abbreviated: "A = 1 OR B" means "A = 1 OR A = B" */
        char lhs[sizeof(last_cmp_lhs)], op[4];
        strcpy(lhs, last_cmp_lhs);
        strcpy(op, last_cmp_op);
        emit_compare(lhs, ref);
        push_cmp_result(op);
    } else {
        emit_compare(ref, "ZERO");
        push_cmp_result("!=");
    }
    if (negated) cg_cond_not();
}

void cg_pop_discard(void) {
    T("    addiu $sp, $sp, 4\n");
}
