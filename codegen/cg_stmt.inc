/* cg_stmt.inc - procedure division statements */

/* ------------------------------------------------------------------ */
/* paragraphs and sections                                            */
/* ------------------------------------------------------------------ */

#define MAX_PARAS 4096

typedef struct {
    char name[64];
    int prog;
    bool defined;
    bool is_section;
    int goto_word;      /* word holding the target of its first GO TO (ALTER), -1 */
} Para;

static Para paras[MAX_PARAS];
static int para_count = 0;
static int cur_para = -1;
static int cur_section_para = -1;

static int para_id(const char *name) {
    for (int i = 0; i < para_count; i++)
        if (paras[i].prog == cur_prog && streq(paras[i].name, name)) return i;
    if (para_count >= MAX_PARAS) {
        cg_error("too many paragraphs");
        return 0;
    }
    Para *p = &paras[para_count];
    memset(p, 0, sizeof(*p));
    snprintf(p->name, sizeof(p->name), "%s", name);
    p->prog = cur_prog;
    p->goto_word = -1;
    return para_count++;
}

/* end of a paragraph / section: return to the PERFORM that ends here */
static void close_para(int id) {
    T("_PE%d:\n    li $a0, %d\n", id, id);
    call_rt("_pend");
}

static void close_current_paragraph(void) {
    if (cur_para >= 0) close_para(cur_para);
    cur_para = -1;
}

static void close_current_section(void) {
    close_current_paragraph();
    if (cur_section_para >= 0) close_para(cur_section_para);
    cur_section_para = -1;
}

void cg_paragraph(const char *name, bool is_section) {
    if (is_section) close_current_section();
    else close_current_paragraph();
    int id = para_id(name);
    paras[id].defined = true;
    paras[id].is_section = is_section;
    T("P%d:    # %s\n", id, name);
    if (is_section) cur_section_para = id;
    else cur_para = id;
    cond_reset();
}

/* ------------------------------------------------------------------ */
/* program entry and exit                                             */
/* ------------------------------------------------------------------ */

static int prog_ra_word[MAX_PROGS];
static int prog_psp_word[MAX_PROGS];

static void emit_goback_sub(void) {
    T("    lw $t0, W%d\n    sw $t0, _RT_PSP\n    lw $ra, W%d\n    jr $ra\n",
      prog_psp_word[cur_prog], prog_ra_word[cur_prog]);
}

void cg_stop_run(void) {
    T("    li $v0, 10\n    syscall\n");
}

void cg_goback(void) {
    if (progs[cur_prog].is_sub) emit_goback_sub();
    else cg_stop_run();
}

static void resolve_using(void);

void cg_procedure_using(const char *list) {
    free(progs[cur_prog].using_list);
    progs[cur_prog].using_list = xstrdup(list);
}

void cg_procedure_start(void) {
    compute_layout(cur_prog);
    progs[cur_prog].proc_started = true;
    if (progs[cur_prog].is_sub) {
        prog_ra_word[cur_prog] = new_word(NULL);
        prog_psp_word[cur_prog] = new_word(NULL);
        T("\n# ===== subprogram %s =====\nPG%d:\n", progs[cur_prog].name, cur_prog);
        T("    sw $ra, W%d\n    lw $t0, _RT_PSP\n    sw $t0, W%d\n", prog_ra_word[cur_prog], prog_psp_word[cur_prog]);
        resolve_using();
    }
    cur_para = -1;
    cur_section_para = -1;
}

/* copy the CALL arguments to the LINKAGE pointers */
static void resolve_using(void) {
    const char *list = progs[cur_prog].using_list;
    if (!list) return;
    const char *cur = list;
    const char *it;
    int k = 0;
    while ((it = list_next(&cur)) != NULL) {
        int i = ref_item(it);
        if (i < 0 || !items[i].linkage || items[i].parent >= 0) {
            cg_error("USING %s: not a LINKAGE SECTION record", it);
            continue;
        }
        T("    lw $t0, _RT_ARGS+%d\n    sw $t0, LP%d\n", 4 * k, i);
        k++;
    }
}

/* ------------------------------------------------------------------ */
/* PERFORM                                                            */
/* ------------------------------------------------------------------ */

static void emit_perform_call(const char *target, const char *thru) {
    int start = para_id(target);
    int end = para_id(thru ? thru : target);
    int ret = new_label();
    use_rt("_pstkovf");
    T("    lw $t2, _RT_PSP\n    la $t0, _RT_PSP\n    bgeu $t2, $t0, _pstkovf\n");
    T("    li $t0, %d\n    la $t1, _L%d\n", end, ret);
    T("    sw $t0, 0($t2)\n    sw $t1, 4($t2)\n    addiu $t2, $t2, 8\n    sw $t2, _RT_PSP\n");
    T("    j P%d\n_L%d:\n", start, ret);
}

void cg_perform(const char *target, const char *thru) {
    emit_perform_call(target, thru);
}

typedef struct {
    int top, end;
    char *var, *by;
    bool inline_loop;
} LoopFrame;

#define MAX_NEST 256
static LoopFrame loops[MAX_NEST];
static int loop_top = 0;

void cg_perform_until_start(void) {
    LoopFrame *f = &loops[loop_top++];
    memset(f, 0, sizeof(*f));
    f->top = new_label();
    f->end = new_label();
    T("_L%d:\n", f->top);
    cond_reset();
}

void cg_perform_until_end(const char *target) {
    LoopFrame *f = &loops[--loop_top];
    pop_reg("$t0");
    T("    bnez $t0, _L%d\n", f->end);
    emit_perform_call(target, NULL);
    T("    j _L%d\n_L%d:\n", f->top, f->end);
    cond_reset();
}

void cg_varying_start(const char *var, const char *from_val, const char *by_val) {
    emit_move(from_val, var, false);
    LoopFrame *f = &loops[loop_top++];
    memset(f, 0, sizeof(*f));
    f->top = new_label();
    f->end = new_label();
    f->var = xstrdup(var);
    f->by = xstrdup(by_val);
    T("_L%d:\n", f->top);
    cond_reset();
}

/* after the UNTIL condition of an inline PERFORM */
void cg_varying_cond(void) {
    LoopFrame *f = &loops[loop_top - 1];
    f->inline_loop = true;
    pop_reg("$t0");
    T("    bnez $t0, _L%d\n", f->end);
    cond_reset();
}

static void emit_increment(const char *var, const char *by, bool up) {
    Node *n = node_bin(up ? '+' : '-', node_leaf(var), parse_expr_text(by));
    int s = emit_num(n);
    node_free(n);
    emit_store_num(var, s, false, false, -1);
}

void cg_varying_inline_end(void) {
    LoopFrame *f = &loops[--loop_top];
    emit_increment(f->var, f->by, true);
    T("    j _L%d\n_L%d:\n", f->top, f->end);
    free(f->var);
    free(f->by);
}

void cg_perform_inline_until_end(void) {
    LoopFrame *f = &loops[--loop_top];
    T("    j _L%d\n_L%d:\n", f->top, f->end);
}

void cg_varying_para_end(const char *target) {
    LoopFrame *f = &loops[--loop_top];
    pop_reg("$t0");
    T("    bnez $t0, _L%d\n", f->end);
    emit_perform_call(target, NULL);
    emit_increment(f->var, f->by, true);
    T("    j _L%d\n_L%d:\n", f->top, f->end);
    free(f->var);
    free(f->by);
    cond_reset();
}

void cg_exit(const char *what) {
    if (!what) return;  /* EXIT: no operation */
    if (streq(what, "PROGRAM")) {
        if (progs[cur_prog].is_sub) emit_goback_sub();
        return;
    }
    if (streq(what, "PERFORM")) {
        for (int i = loop_top - 1; i >= 0; i--)
            if (loops[i].inline_loop) {
                T("    j _L%d\n", loops[i].end);
                return;
            }
        cg_error("EXIT PERFORM outside an inline PERFORM");
        return;
    }
    if (streq(what, "PARAGRAPH")) {
        if (cur_para >= 0) T("    j _PE%d\n", cur_para);
        else if (cur_section_para >= 0) T("    j _PE%d\n", cur_section_para);
        return;
    }
    if (streq(what, "SECTION")) {
        if (cur_section_para >= 0) T("    j _PE%d\n", cur_section_para);
        else cg_error("EXIT SECTION outside a section");
        return;
    }
    cg_error("unsupported EXIT %s", what);
}

void cg_goto(const char *target) {
    int id = para_id(target);
    int cp = cur_para >= 0 ? cur_para : cur_section_para;
    if (cp >= 0 && paras[cp].goto_word < 0) {
        /* the first GO TO of a paragraph can be changed by ALTER */
        char init[32];
        snprintf(init, sizeof(init), "P%d", id);
        paras[cp].goto_word = new_word(init);
        T("    lw $t0, W%d\n    jr $t0\n", paras[cp].goto_word);
        return;
    }
    T("    j P%d\n", id);
}

void cg_alter(const char *para, const char *target) {
    int p = para_id(para);
    int t = para_id(target);
    if (paras[p].goto_word < 0) {
        char init[32];
        snprintf(init, sizeof(init), "P%d", t);
        paras[p].goto_word = new_word(init);
    }
    T("    la $t0, P%d\n    sw $t0, W%d\n", t, paras[p].goto_word);
}

/* ------------------------------------------------------------------ */
/* IF / EVALUATE                                                      */
/* ------------------------------------------------------------------ */

typedef struct {
    int else_label, end_label;
    bool has_else;
} IfFrame;

static IfFrame ifs[MAX_NEST];
static int if_top = 0;

void cg_if_start(void) {
    IfFrame *f = &ifs[if_top++];
    f->else_label = new_label();
    f->end_label = new_label();
    f->has_else = false;
    pop_reg("$t0");
    T("    beqz $t0, _L%d\n", f->else_label);
    cond_reset();
}

void cg_if_else(void) {
    IfFrame *f = &ifs[if_top - 1];
    f->has_else = true;
    T("    j _L%d\n_L%d:\n", f->end_label, f->else_label);
}

void cg_if_end(void) {
    IfFrame *f = &ifs[--if_top];
    if (f->has_else) T("_L%d:\n", f->end_label);
    else T("_L%d:\n", f->else_label);
}

typedef struct {
    char *subject;
    int end_label;
    int body_label, next_label;
    bool in_heads;
} EvalFrame;

static EvalFrame evals[MAX_NEST];
static int eval_top = 0;

void cg_eval_start(const char *subject) {
    EvalFrame *f = &evals[eval_top++];
    memset(f, 0, sizeof(*f));
    f->subject = xstrdup(subject);
    f->end_label = new_label();
}

static EvalFrame *eval_head(void) {
    EvalFrame *f = &evals[eval_top - 1];
    if (!f->in_heads) {
        f->in_heads = true;
        f->body_label = new_label();
        f->next_label = new_label();
    }
    return f;
}

static void eval_when_cmp(const char *val, const char *op) {
    EvalFrame *f = eval_head();
    if (streq(f->subject, "TRUE") || streq(f->subject, "FALSE")) {
        cond_reset();
        cg_cond_name(val, streq(f->subject, "FALSE"));
        pop_reg("$t0");
        T("    bnez $t0, _L%d\n", f->body_label);
        return;
    }
    emit_compare(f->subject, val);
    if (strcmp(op, "==") == 0) T("    beqz $v0, _L%d\n", f->body_label);
    else if (strcmp(op, "<") == 0) T("    bltz $v0, _L%d\n", f->body_label);
    else T("    bgtz $v0, _L%d\n", f->body_label);
}

void cg_eval_when_eq(const char *val) { eval_when_cmp(val, "=="); }
void cg_eval_when_lt(const char *val) { eval_when_cmp(val, "<"); }
void cg_eval_when_gt(const char *val) { eval_when_cmp(val, ">"); }

void cg_eval_when_numeric(bool negated) {
    EvalFrame *f = eval_head();
    emit_is_numeric(f->subject);
    T("    %s $v0, _L%d\n", negated ? "beqz" : "bnez", f->body_label);
}

void cg_eval_when_other(void) {
    EvalFrame *f = eval_head();
    T("    j _L%d\n", f->body_label);
}

void cg_eval_when_body(void) {
    EvalFrame *f = &evals[eval_top - 1];
    T("    j _L%d\n_L%d:\n", f->next_label, f->body_label);
    f->in_heads = false;
}

void cg_eval_when_end(void) {
    EvalFrame *f = &evals[eval_top - 1];
    T("    j _L%d\n_L%d:\n", f->end_label, f->next_label);
}

void cg_eval_end(void) {
    EvalFrame *f = &evals[--eval_top];
    T("_L%d:\n", f->end_label);
    free(f->subject);
}

/* ------------------------------------------------------------------ */
/* MOVE                                                               */
/* ------------------------------------------------------------------ */

/* move an alphanumeric location (src) to the item dst; src must be the
   last thing pushed when it is a stack location */
static void move_loc_to(Loc src, const char *dst) {
    Ref r;
    if (!parse_ref(dst, &r, true)) {
        if (src.stack) T("    addiu $sp, $sp, 8\n");
        return;
    }
    Item *it = &items[r.item];
    if ((it->cat == CAT_NUM || it->cat == CAT_NEDIT) && !r.has_rm) {
        load_loc(&src, "$a0", "$a1");
        /* de-editing a numeric-edited item is lenient; text is validated */
        bool edited = src.item >= 0 && items[src.item].cat == CAT_NEDIT;
        T("    li $a2, %d\n    li $a3, %d\n", it->scale, edited ? 0 : 1);
        call_rt("_aparses");
        emit_store_num(dst, it->scale, false, false, -1);
        return;
    }
    Loc d = loc_ref(&r);
    load_loc(&d, "$a0", "$a1");
    if (src.stack) {
        T("    lw $a3, 0($sp)\n    lw $a2, 4($sp)\n    addiu $sp, $sp, 8\n");
    } else {
        T("    la $a2, %s\n    li $a3, %d\n", src.addr, src.len);
    }
    call_rt(it->justified ? "_amovej" : "_amove");
}

static void emit_fill(const char *dst, int byte) {
    Ref r;
    if (!parse_ref(dst, &r, true)) return;
    Item *it = &items[r.item];
    if (byte == '0' && it->cat == CAT_NEDIT && !r.has_rm) {
        load_const(0, 0);
        emit_store_num(dst, 0, false, false, -1);
        return;
    }
    Loc d = loc_ref(&r);
    load_loc(&d, "$a0", "$a1");
    T("    li $a2, %d\n", byte);
    call_rt("_afill");
}

static void emit_move(const char *src, const char *dst, bool all) {
    Ref r;
    if (!parse_ref(dst, &r, true)) return;
    Item *d = &items[r.item];
    bool dnum = (d->cat == CAT_NUM || d->cat == CAT_NEDIT) && !r.has_rm;
    int fb = figurative_byte(src);

    if (fb >= 0) {
        emit_fill(dst, fb);
        return;
    }
    if (all) {
        char buf[1024];
        int n;
        if (is_quoted(src)) n = unquote(src, buf, sizeof(buf));
        else n = snprintf(buf, sizeof(buf), "%s", src);
        if (n == 1) {
            emit_fill(dst, (unsigned char)buf[0]);
            return;
        }
        Loc p = loc_lit_bytes(buf, n);
        Loc dl = loc_ref(&r);
        load_loc(&dl, "$a0", "$a1");
        T("    la $a2, %s\n    li $a3, %d\n", p.addr, p.len);
        call_rt("_apat");
        return;
    }
    if (streq(src, "TRUE") || streq(src, "FALSE")) {
        cg_error("MOVE %s is not valid", src);
        return;
    }

    if (dnum) {
        if (is_quoted(src)) {
            char buf[1024];
            long long m;
            int sc;
            int n = unquote(src, buf, sizeof(buf));
            aparse_c(buf, n, decimal_comma() ? ',' : '.', &m, &sc);
            load_const(0, (double)m);
            emit_store_num(dst, sc, false, false, -1);
            return;
        }
        int k = operand_kind(src);
        int si = ref_item(src);
        if (k == OK_NUMVAL || (si >= 0 && items[si].cat == CAT_NEDIT)) {
            int s = emit_num_text(src);
            emit_store_num(dst, s, false, false, -1);
            return;
        }
        /* group / alphanumeric source */
        if (si >= 0 && items[si].cat == CAT_GROUP) {
            Loc s = prepare_loc(src);
            Loc dl = loc_ref(&r);
            load_loc(&dl, "$a0", "$a1");
            if (s.stack) T("    lw $a3, 0($sp)\n    lw $a2, 4($sp)\n    addiu $sp, $sp, 8\n");
            else T("    la $a2, %s\n    li $a3, %d\n", s.addr, s.len);
            call_rt("_amove");
            return;
        }
        Loc s = prepare_loc(src);
        move_loc_to(s, dst);
        return;
    }

    /* alphanumeric / group destination */
    int si = ref_item(src);
    if (si >= 0 && items[si].cat == CAT_NUM && d->cat != CAT_GROUP) {
        /* numeric item to alphanumeric: digits without the sign */
        Loc s = prepare_loc(src);
        Loc dl = loc_ref(&r);
        load_loc(&dl, "$a0", "$a1");
        if (s.stack) T("    lw $a3, 0($sp)\n    lw $a2, 4($sp)\n    addiu $sp, $sp, 8\n");
        else T("    la $a2, %s\n    li $a3, %d\n", s.addr, s.len);
        call_rt("_amoven");
        return;
    }
    if (strncasecmp(src, "FUNCTION ", 9) == 0 && !is_alnum_function(src)) {
        int s = emit_num_text(src);
        emit_store_num(dst, s, false, false, -1);
        return;
    }
    if (is_expression(src)) {
        cg_error("arithmetic expression in MOVE: %s", src);
        return;
    }
    Loc s = prepare_loc(src);
    Loc dl = loc_ref(&r);
    load_loc(&dl, "$a0", "$a1");
    if (s.stack) T("    lw $a3, 0($sp)\n    lw $a2, 4($sp)\n    addiu $sp, $sp, 8\n");
    else T("    la $a2, %s\n    li $a3, %d\n", s.addr, s.len);
    call_rt(d->justified && !r.has_rm ? "_amovej" : "_amove");
}

void cg_move(const char *src, const char *dst_list) {
    const char *cur = dst_list;
    const char *d;
    while ((d = list_next(&cur)) != NULL) {
        char dst[1024];
        snprintf(dst, sizeof(dst), "%s", d);
        emit_move(src, dst, false);
    }
}

void cg_move_all(const char *src, const char *dst_list) {
    const char *cur = dst_list;
    const char *d;
    while ((d = list_next(&cur)) != NULL) {
        char dst[1024];
        snprintf(dst, sizeof(dst), "%s", d);
        emit_move(src, dst, true);
    }
}

/* CORRESPONDING pairs: elementary items with the same name path under two groups */
static bool same_path(int a, int ga, int b, int gb) {
    while (a != ga && b != gb) {
        if (a < 0 || b < 0) return false;
        if (strcasecmp(items[a].name, items[b].name) != 0) return false;
        a = items[a].parent;
        b = items[b].parent;
    }
    return a == ga && b == gb;
}

typedef void (*CorrFn)(int src, int dst, void *ctx);

static void for_each_corr(const char *src, const char *dst, CorrFn fn, void *ctx) {
    int gs = ref_item(src), gd = ref_item(dst);
    if (gs < 0 || gd < 0) {
        cg_error("CORRESPONDING needs two group items (%s, %s)", src, dst);
        return;
    }
    for (int a = gs + 1; a < item_count && item_has_ancestor(a, gs); a++) {
        if (!items[a].name[0] || items[a].cat == CAT_COND || items[a].redefines >= 0) continue;
        if (items[a].has_occurs) continue;
        for (int b = gd + 1; b < item_count && item_has_ancestor(b, gd); b++) {
            if (!items[b].name[0] || items[b].cat == CAT_COND || items[b].redefines >= 0) continue;
            if (!is_elementary(a) && !is_elementary(b)) continue;
            if (same_path(a, gs, b, gd)) {
                if (is_elementary(a) || is_elementary(b)) fn(a, b, ctx);
                break;
            }
        }
    }
}

static void corr_move(int s, int d, void *ctx) {
    (void)ctx;
    char a[32], b[32];
    item_ref_text(s, a, sizeof(a));
    item_ref_text(d, b, sizeof(b));
    emit_move(a, b, false);
}

void cg_move_corr(const char *src, const char *dst) {
    for_each_corr(src, dst, corr_move, NULL);
}

/* ------------------------------------------------------------------ */
/* INITIALIZE                                                         */
/* ------------------------------------------------------------------ */

static int init_images = 0;
static CodeBuf init_buf;   /* images used by INITIALIZE */

void cg_initialize(const char *dst_list) {
    const char *cur = dst_list;
    const char *d;
    while ((d = list_next(&cur)) != NULL) {
        char dst[1024];
        snprintf(dst, sizeof(dst), "%s", d);
        Ref r;
        if (!parse_ref(dst, &r, true)) continue;
        int i = r.item;
        int size = items[i].size;
        unsigned char *img = malloc((size_t)size + 1);
        unsigned char *mask = calloc((size_t)size + 1, 1);
        memset(img, ' ', (size_t)size);
        /* one occurrence of the item, relative to its own offset */
        int occ = items[i].occurs;
        items[i].occurs = 1;
        int save_off = items[i].offset;
        init_item(i, img, 0, false, true, mask);
        items[i].occurs = occ;
        items[i].offset = save_off;
        if (is_elementary(i)) memset(mask, 1, (size_t)size);
        int n = init_images++;
        cb_appendf(&init_buf, "_IM%d:\n", n);
        emit_bytes(&init_buf, img, size);
        cb_appendf(&init_buf, "_IK%d:\n", n);
        emit_bytes(&init_buf, mask, size);
        free(img);
        free(mask);
        Loc l = loc_ref(&r);
        load_loc(&l, "$a0", "$a1");
        T("    la $a2, _IM%d\n    la $a3, _IK%d\n", n, n);
        call_rt("_imgcopy");
    }
}

/* ------------------------------------------------------------------ */
/* DISPLAY / ACCEPT                                                   */
/* ------------------------------------------------------------------ */

static bool is_screen_name(const char *name);
static void emit_display_screen(const char *name);
static void emit_accept_screen(const char *name);

static void display_text(const char *bytes, int len) {
    Loc l = loc_lit_bytes(bytes, len);
    T("    la $a0, %s\n    li $v0, 4\n    syscall\n", l.addr);
}

static void emit_display_value(const char *val) {
    int fb = figurative_byte(val);
    if (fb >= 0) {
        char c = (char)fb;
        T("    li $a0, %d\n    li $v0, 11\n    syscall\n", (unsigned char)c);
        return;
    }
    if (is_quoted(val)) {
        char buf[1024];
        int n = unquote(val, buf, sizeof(buf));
        if (n > 0 && !memchr(buf, 0, (size_t)n)) display_text(buf, n);
        else if (n > 0) {
            Loc l = loc_lit_bytes(buf, n);
            load_loc(&l, "$a0", "$a1");
            call_rt("_aprint");
        }
        return;
    }
    if (is_numeric_literal(val)) {
        char buf[128];
        snprintf(buf, sizeof(buf), "%s", val[0] == '+' ? val + 1 : val);
        if (decimal_comma())
            for (char *p = buf; *p; p++) if (*p == '.') *p = ',';
        display_text(buf, (int)strlen(buf));
        return;
    }
    if (strncasecmp(val, "FUNCTION ", 9) == 0) {
        if (is_alnum_function(val)) {
            Loc l = emit_func_alnum(val);
            load_loc(&l, "$a0", "$a1");
            call_rt("_aprint");
            return;
        }
        FuncCall f;
        parse_function(val, &f);
        int s = emit_num_text(val);
        T("    mov.d $f12, $f0\n");
        if (is_integer_function(f.name)) {
            if (s > 0) adjust_scale(12, s, SCALE_REAL);
            call_rt("_vdisp9");
        } else {
            T("    li $a3, %d\n", s);
            call_rt("_vdisp");
        }
        return;
    }
    if (streq(val, "TRUE") || streq(val, "FALSE")) {
        display_text(val, (int)strlen(val));
        return;
    }
    Ref r;
    if (!parse_ref(val, &r, true)) return;
    Item *it = &items[r.item];
    Loc l = loc_ref(&r);
    load_loc(&l, "$a0", "$a1");
    if (it->cat == CAT_NUM && !r.has_rm) {
        T("    li $a2, %d\n    li $a3, %d\n", it->sign ? 1 : 0, it->scale);
        call_rt("_ndisp");
    } else {
        call_rt("_aprint");
    }
}

void cg_display_item(const char *val) {
    if (is_screen_name(val)) {
        emit_display_screen(val);
        return;
    }
    emit_display_value(val);
}

void cg_display_newline(void) {
    T("    li $a0, 10\n    li $v0, 11\n    syscall\n");
}

void cg_accept(const char *dst) {
    if (is_screen_name(dst)) {
        emit_accept_screen(dst);
        return;
    }
    call_rt("_accept");
    /* numeric target: GnuCOBOL keeps only as many characters as the field */
    int di = ref_item(dst);
    if (di >= 0 && (items[di].cat == CAT_NUM || items[di].cat == CAT_NEDIT)) {
        int l = new_label();
        T("    li $t0, %d\n    ble $v1, $t0, _L%d\n    move $v1, $t0\n_L%d:\n", items[di].size, l, l);
    }
    Loc s = loc_from_regs("$v0", "$v1");
    move_loc_to(s, dst);
}

void cg_accept_from(const char *dst, const char *src, const char *fmt) {
    int code = 0;
    if (streq(src, "DATE")) code = (fmt && streq(fmt, "YYYYMMDD")) ? 2 : 1;
    else if (streq(src, "TIME")) code = 3;
    else if (streq(src, "DAY")) code = (fmt && streq(fmt, "YYYYDDD")) ? 5 : 4;
    else if (streq(src, "DAY-OF-WEEK")) code = 6;
    if (!code) {
        cg_warning("ACCEPT FROM %s is not supported; reading the keyboard", src);
        cg_accept(dst);
        return;
    }
    T("    li $a0, %d\n", code);
    call_rt("_dtfmt");
    Loc s = loc_from_regs("$v0", "$v1");
    move_loc_to(s, dst);
}

/* ------------------------------------------------------------------ */
/* SET                                                                */
/* ------------------------------------------------------------------ */

void cg_set(const char *dst_list, const char *val) {
    const char *cur = dst_list;
    const char *d;
    while ((d = list_next(&cur)) != NULL) {
        char dst[1024];
        snprintf(dst, sizeof(dst), "%s", d);
        int i = ref_item(dst);
        if (i >= 0 && items[i].cat == CAT_COND) {
            if (!streq(val, "TRUE")) {
                cg_error("SET %s TO %s: only TRUE is supported", dst, val);
                continue;
            }
            if (items[i].nvalues == 0) continue;
            Ref r;
            parse_ref(dst, &r, false);
            char var[REF_TXT * 4];
            int n = snprintf(var, sizeof(var), "#%d", items[i].parent);
            if (r.nsubs > 0) {
                n += snprintf(var + n, sizeof(var) - (size_t)n, "(");
                for (int k = 0; k < r.nsubs; k++)
                    n += snprintf(var + n, sizeof(var) - (size_t)n, "%s%s", k ? ", " : "", r.subs[k]);
                snprintf(var + n, sizeof(var) - (size_t)n, ")");
            }
            emit_move(items[i].values[0], var, false);
            continue;
        }
        emit_move(val, dst, false);
    }
}

void cg_set_updown(const char *dst_list, const char *val, bool up) {
    const char *cur = dst_list;
    const char *d;
    while ((d = list_next(&cur)) != NULL) {
        char dst[1024];
        snprintf(dst, sizeof(dst), "%s", d);
        emit_increment(dst, val, up);
    }
}

/* ------------------------------------------------------------------ */
/* arithmetic statements and exception phrases                        */
/* ------------------------------------------------------------------ */

typedef struct {
    char *dst;
    Node *expr;
} Assign;

#define MAX_ASSIGN 64
static Assign pend[MAX_ASSIGN];
static int pend_count = 0;
static bool pend_active = false;
static bool pend_rounded = false;

static int last_exc_word = -1;

typedef struct {
    int word;
    int label;
} ExcFrame;

static ExcFrame excs[MAX_NEST];
static int exc_top = 0;

static void pend_add(const char *dst, Node *expr) {
    if (pend_count >= MAX_ASSIGN) {
        cg_error("too many targets");
        node_free(expr);
        return;
    }
    pend[pend_count].dst = xstrdup(dst);
    pend[pend_count].expr = expr;
    pend_count++;
    pend_active = true;
}

static void arith_emit(bool check) {
    if (!pend_active) return;
    pend_active = false;
    int w = new_word(NULL);
    last_exc_word = w;
    T("    sw $zero, _RT_DIVZ\n    sw $zero, W%d\n", w);
    for (int i = 0; i < pend_count; i++) {
        int s = emit_num(pend[i].expr);
        emit_store_num(pend[i].dst, s, pend_rounded, check, w);
        node_free(pend[i].expr);
        free(pend[i].dst);
    }
    pend_count = 0;
}

void cg_arith_flush(void) {
    arith_emit(false);
}

void cg_exc_begin(bool negated) {
    if (pend_active) arith_emit(true);
    if (last_exc_word < 0) {
        cg_error("exception phrase without a statement");
        last_exc_word = new_word(NULL);
    }
    ExcFrame *f = &excs[exc_top++];
    f->word = last_exc_word;
    f->label = new_label();
    T("    lw $t0, W%d\n    %s $t0, _L%d\n", f->word, negated ? "bnez" : "beqz", f->label);
}

void cg_exc_end(void) {
    ExcFrame *f = &excs[--exc_top];
    T("_L%d:\n", f->label);
    last_exc_word = f->word;
}

/* sum of a value list as an expression tree */
static Node *sum_tree(const char *val_list) {
    Node *sum = NULL;
    const char *cur = val_list;
    const char *v;
    while ((v = list_next(&cur)) != NULL) {
        Node *n = parse_expr_text(v);
        sum = sum ? node_bin('+', sum, n) : n;
    }
    return sum ? sum : node_leaf("0");
}

static void each_target(const char *list, void (*fn)(const char *dst, void *ctx), void *ctx) {
    const char *cur = list;
    const char *d;
    while ((d = list_next(&cur)) != NULL) {
        char dst[1024];
        snprintf(dst, sizeof(dst), "%s", d);
        fn(dst, ctx);
    }
}

typedef struct {
    const char *values;
    const char *to_list;
    char op;
    bool reverse;   /* dst op values (SUBTRACT) vs values op dst */
} ArithCtx;

static void add_to_target(const char *dst, void *ctx) {
    ArithCtx *c = ctx;
    Node *n = c->reverse ? node_bin(c->op, node_leaf(dst), sum_tree(c->values))
                         : node_bin(c->op, sum_tree(c->values), node_leaf(dst));
    pend_add(dst, n);
}

static void giving_target(const char *dst, void *ctx) {
    ArithCtx *c = ctx;
    Node *n = sum_tree(c->values);
    if (c->to_list) {
        if (c->op == '+') n = node_bin('+', n, sum_tree(c->to_list));
        else n = node_bin('-', sum_tree(c->to_list), n);
    }
    pend_add(dst, n);
}

void cg_add(const char *val_list, const char *dst_list, const char *giving_list, bool rounded) {
    pend_rounded = rounded;
    ArithCtx c = { val_list, dst_list, '+', true };
    if (giving_list) each_target(giving_list, giving_target, &c);
    else each_target(dst_list, add_to_target, &c);
}

void cg_subtract(const char *val_list, const char *dst_list, const char *giving_list, bool rounded) {
    pend_rounded = rounded;
    ArithCtx c = { val_list, dst_list, '-', true };
    if (giving_list) each_target(giving_list, giving_target, &c);
    else each_target(dst_list, add_to_target, &c);
}

static void multiply_target(const char *dst, void *ctx) {
    ArithCtx *c = ctx;
    pend_add(dst, node_bin('*', parse_expr_text(c->values), node_leaf(dst)));
}

static void multiply_giving(const char *dst, void *ctx) {
    ArithCtx *c = ctx;
    pend_add(dst, node_bin('*', parse_expr_text(c->values), parse_expr_text(c->to_list)));
}

void cg_multiply(const char *val, const char *dst_list, const char *giving_list, bool rounded) {
    pend_rounded = rounded;
    ArithCtx c = { val, dst_list, '*', false };
    if (giving_list) each_target(giving_list, multiply_giving, &c);
    else each_target(dst_list, multiply_target, &c);
}

static void divide_into_target(const char *dst, void *ctx) {
    ArithCtx *c = ctx;
    pend_add(dst, node_bin('/', node_leaf(dst), parse_expr_text(c->values)));
}

typedef struct {
    const char *dividend, *divisor;
} DivCtx;

static void divide_giving(const char *dst, void *ctx) {
    DivCtx *c = ctx;
    pend_add(dst, node_bin('/', parse_expr_text(c->dividend), parse_expr_text(c->divisor)));
}

void cg_divide(const char *v1, const char *v2, const char *giving_list, const char *rem, bool into_mode, bool rounded) {
    pend_rounded = rounded;
    if (!giving_list) {
        /* DIVIDE v1 INTO v2-list */
        ArithCtx c = { v1, NULL, '/', false };
        each_target(v2, divide_into_target, &c);
        return;
    }
    DivCtx c;
    c.dividend = into_mode ? v2 : v1;
    c.divisor = into_mode ? v1 : v2;
    each_target(giving_list, divide_giving, &c);
    if (rem) {
        /* remainder = dividend - quotient * divisor (with the stored quotient) */
        const char *cur = giving_list;
        const char *q = list_next(&cur);
        char quot[1024];
        snprintf(quot, sizeof(quot), "%s", q ? q : "0");
        Node *n = node_bin('-', parse_expr_text(c.dividend),
                           node_bin('*', node_leaf(quot), parse_expr_text(c.divisor)));
        pend_add(rem, n);
    }
}

static void corr_add(int s, int d, void *ctx) {
    char a[32], b[32];
    item_ref_text(s, a, sizeof(a));
    item_ref_text(d, b, sizeof(b));
    if (items[s].cat != CAT_NUM || (items[d].cat != CAT_NUM && items[d].cat != CAT_NEDIT)) return;
    char op = *(char *)ctx;
    pend_add(b, node_bin(op, node_leaf(b), node_leaf(a)));
}

void cg_add_corr(const char *src, const char *dst, bool rounded) {
    pend_rounded = rounded;
    char op = '+';
    for_each_corr(src, dst, corr_add, &op);
    if (!pend_active) { pend_active = true; }
}

void cg_subtract_corr(const char *src, const char *dst, bool rounded) {
    pend_rounded = rounded;
    char op = '-';
    for_each_corr(src, dst, corr_add, &op);
    if (!pend_active) { pend_active = true; }
}

/* COMPUTE: the expression was pushed with cg_expr_push / cg_expr_op */
static Node *expr_stack[MAX_NEST];
static int expr_top = 0;

void cg_expr_push(const char *val) {
    if (expr_top < MAX_NEST) expr_stack[expr_top++] = parse_expr_text(val);
}

void cg_expr_op(char op) {
    if (expr_top < 2) {
        cg_error("internal: expression stack underflow");
        return;
    }
    Node *r = expr_stack[--expr_top];
    Node *l = expr_stack[--expr_top];
    expr_stack[expr_top++] = node_bin(op, l, r);
}

void cg_compute_store(const char *dst, bool rounded) {
    if (expr_top < 1) {
        cg_error("internal: empty expression");
        return;
    }
    Node *n = expr_stack[--expr_top];
    expr_top = 0;
    pend_rounded = rounded;
    pend_add(dst, n);
}

/* ------------------------------------------------------------------ */
/* SEARCH                                                             */
/* ------------------------------------------------------------------ */

typedef struct {
    int table;
    char index[REF_TXT];
    int loop, at_end, end, next;
    bool has_at_end, first_when;
} SearchFrame;

static SearchFrame searches[MAX_NEST];
static int search_top = 0;

void cg_search_start(const char *table, bool all) {
    SearchFrame *f = &searches[search_top++];
    memset(f, 0, sizeof(*f));
    f->table = ref_item(table);
    f->loop = new_label();
    f->at_end = new_label();
    f->end = new_label();
    f->first_when = true;
    f->next = -1;
    if (f->table < 0 || items[f->table].index_item < 0) {
        cg_error("SEARCH %s: table without INDEXED BY", table);
        snprintf(f->index, sizeof(f->index), "ZERO");
        return;
    }
    item_ref_text(items[f->table].index_item, f->index, sizeof(f->index));
    if (all) emit_move("1", f->index, false);
    T("    j _L%d\n", f->loop);
}

void cg_search_at_end_begin(void) {
    SearchFrame *f = &searches[search_top - 1];
    f->has_at_end = true;
    T("_L%d:\n", f->at_end);
}

void cg_search_at_end_end(void) {
    SearchFrame *f = &searches[search_top - 1];
    T("    j _L%d\n", f->end);
}

void cg_search_when_begin(void) {
    SearchFrame *f = &searches[search_top - 1];
    if (f->first_when) {
        f->first_when = false;
        T("_L%d:\n", f->loop);
        if (f->table >= 0) {
            emit_int_text(f->index);
            T("    li $t0, %d\n    bgt $v0, $t0, _L%d\n", items[f->table].occurs,
              f->has_at_end ? f->at_end : f->end);
            T("    blez $v0, _L%d\n", f->has_at_end ? f->at_end : f->end);
        }
    } else {
        T("_L%d:\n", f->next);
    }
    cond_reset();
}

void cg_search_when_cond(void) {
    SearchFrame *f = &searches[search_top - 1];
    f->next = new_label();
    pop_reg("$t0");
    T("    beqz $t0, _L%d\n", f->next);
    cond_reset();
}

void cg_search_when_end(void) {
    SearchFrame *f = &searches[search_top - 1];
    T("    j _L%d\n", f->end);
}

void cg_search_end(void) {
    SearchFrame *f = &searches[--search_top];
    if (f->next >= 0) T("_L%d:\n", f->next);
    emit_increment(f->index, "1", true);
    T("    j _L%d\n", f->loop);
    if (!f->has_at_end) T("_L%d:\n", f->at_end);
    T("_L%d:\n", f->end);
}
