/* cg_io.inc - files, SORT, INSPECT, UNSTRING, CALL, screens, programs, output */

/* ------------------------------------------------------------------ */
/* files                                                              */
/* ------------------------------------------------------------------ */

static bool file_name_is_item(const FileDef *f) {
    return f->assign && !is_quoted(f->assign) && ref_item(f->assign) >= 0;
}

/* after a file operation: $v0 = status -> FILE STATUS item / runtime error.
 * With defer_word >= 0 (OPEN/CLOSE of several files) a file without FILE
 * STATUS only saves its status there: like GnuCOBOL, the runtime error is
 * raised only for the last file of the statement (emit_deferred_status). */
static void emit_file_status_ex(int fi, int defer_word) {
    FileDef *f = &files[fi];
    if (!f->status && defer_word >= 0) {
        T("    sw $v0, W%d\n", defer_word);
        return;
    }
    T("    move $a0, $v0\n");
    if (f->status) {
        Loc l = prepare_loc(f->status);
        push_reg("$a0");
        load_loc(&l, "$a1", NULL);
        pop_reg("$a0");
        if (defer_word >= 0) T("    sw $zero, W%d\n", defer_word);
    } else {
        T("    li $a1, 0\n");
    }
    T("    la $a2, FN%d\n", fi);
    call_rt("_fstat");
}

static void emit_file_status(int fi) { emit_file_status_ex(fi, -1); }

static int open_word = -1, open_last = -1;

static void emit_deferred_status(void) {
    if (open_word >= 0 && open_last >= 0 && !files[open_last].status) {
        T("    lw $a0, W%d\n    li $a1, 0\n    la $a2, FN%d\n", open_word, open_last);
        call_rt("_fstat");
    }
    open_word = open_last = -1;
}

static int file_or_error(const char *name) {
    int fi = find_file(name);
    if (fi < 0) cg_error("unknown file %s", name);
    return fi;
}

void cg_open(const char *mode, const char *file_name) {
    int fi = file_or_error(file_name);
    if (fi < 0) return;
    FileDef *f = &files[fi];
    if (file_name_is_item(f)) {
        Loc l = prepare_loc(f->assign);
        load_loc(&l, "$a1", "$a2");
        T("    lw $a0, F%d+24\n", fi);
        call_rt("_fname");
    }
    int m = streq(mode, "INPUT") ? 1 : streq(mode, "OUTPUT") ? 2 : streq(mode, "IO") ? 3 : 4;
    T("    la $a0, F%d\n    li $a1, %d\n", fi, m);
    call_rt("_fopen");
    if (open_word < 0) open_word = new_word(NULL);
    open_last = fi;
    emit_file_status_ex(fi, open_word);
}

void cg_open_end(void) { emit_deferred_status(); }

void cg_close(const char *file_list) {
    const char *cur = file_list;
    const char *n;
    while ((n = list_next(&cur)) != NULL) {
        int fi = file_or_error(n);
        if (fi < 0) continue;
        T("    la $a0, F%d\n", fi);
        call_rt("_fclose");
        if (open_word < 0) open_word = new_word(NULL);
        open_last = fi;
        emit_file_status_ex(fi, open_word);
    }
    emit_deferred_status();
}

/* exception word for AT END / INVALID KEY: status 10 or 2x */
static void set_file_exc_word(void) {
    int w = new_word(NULL);
    last_exc_word = w;
    int l1 = new_label(), l2 = new_label();
    T("    li $t0, 1\n    beq $v0, 10, _L%d\n", l1);
    T("    li $t0, 0\n    blt $v0, 20, _L%d\n    bge $v0, 30, _L%d\n    li $t0, 1\n", l2, l2);
    T("_L%d:\n_L%d:\n    sw $t0, W%d\n", l1, l2, w);
}

void cg_read(const char *file_name, const char *into_var) {
    int fi = file_or_error(file_name);
    if (fi < 0) { last_exc_word = new_word(NULL); return; }
    T("    la $a0, F%d\n", fi);
    call_rt("_fread");
    emit_file_status(fi);
    push_reg("$v0");
    set_file_exc_word();
    pop_reg("$v0");
    if (into_var && files[fi].record >= 0) {
        int skip = new_label();
        T("    bnez $v0, _L%d\n", skip);
        char rec[32];
        item_ref_text(files[fi].record, rec, sizeof(rec));
        Loc s = prepare_loc(rec);
        s.len = files[fi].rec_size;
        move_loc_to(s, into_var);
        T("_L%d:\n", skip);
    }
}

void cg_write(const char *rec_name, const char *from_val) {
    int ri = ref_item(rec_name);
    if (ri < 0 || items[ri].file < 0) {
        cg_error("WRITE %s: not a file record", rec_name);
        last_exc_word = new_word(NULL);
        return;
    }
    int fi = items[ri].file;
    if (from_val) emit_move(from_val, rec_name, false);
    T("    la $a0, F%d\n    li $a1, %d\n", fi, items[ri].size * items[ri].occurs);
    call_rt("_fwrite");
    emit_file_status(fi);
    set_file_exc_word();
}

void cg_start(const char *file_name) {
    int fi = file_or_error(file_name);
    (void)fi;
    cg_warning("START is emulated as a no-op on sequential files");
    T("    li $v0, 0\n");
    set_file_exc_word();
}

/* SORT file ON ASCENDING KEY k USING in GIVING out */
static int sort_file = -1;
static CodeBuf sort_buf;
static int sort_tables = 0;
static int sort_key_count = 0;
static char sort_keys_txt[4096];

void cg_sort_begin(const char *sd_file) {
    sort_file = file_or_error(sd_file);
    sort_key_count = 0;
    sort_keys_txt[0] = '\0';
}

void cg_sort_key(const char *key, bool descending) {
    int k = ref_item(key);
    if (k < 0 || sort_file < 0) {
        cg_error("SORT key %s unknown", key);
        return;
    }
    int rec = files[sort_file].record;
    int off = items[k].offset - (rec >= 0 ? items[rec].offset : 0);
    size_t n = strlen(sort_keys_txt);
    snprintf(sort_keys_txt + n, sizeof(sort_keys_txt) - n, ", %d, %d, %d, %d", off, items[k].size,
             descending ? 1 : 0, items[k].cat == CAT_NUM ? 1 : 0);
    sort_key_count++;
}

void cg_sort_end(const char *using_file, const char *giving_file) {
    int in = file_or_error(using_file), out = file_or_error(giving_file);
    if (in < 0 || out < 0 || sort_file < 0) return;
    int t = sort_tables++;
    cb_appendf(&sort_buf, "_SK%d: .word %d%s\n", t, sort_key_count, sort_keys_txt);
    T("    la $a0, F%d\n    la $a1, F%d\n    la $a2, _SK%d\n    li $a3, %d\n", in, out, t,
      files[sort_file].rec_size);
    call_rt("_fsort");
}

/* ------------------------------------------------------------------ */
/* INSPECT                                                            */
/* ------------------------------------------------------------------ */

static char *insp_before = NULL, *insp_after = NULL;

void cg_inspect_begin(const char *subject) {
    Loc s = prepare_loc(subject);
    load_loc(&s, "$a0", "$a1");
    T("    sw $a0, _RT_IP\n    sw $a1, _RT_IP+4\n");
    free(insp_before); insp_before = NULL;
    free(insp_after); insp_after = NULL;
}

void cg_inspect_delim(bool before, const char *val) {
    char **slot = before ? &insp_before : &insp_after;
    free(*slot);
    *slot = xstrdup(val);
}

/* operand of INSPECT: figurative constants are one character (or n) */
static Loc insp_operand(const char *val, int fig_len) {
    int fb = figurative_byte(val);
    if (fb >= 0) {
        char buf[256];
        if (fig_len < 1) fig_len = 1;
        if (fig_len > 255) fig_len = 255;
        memset(buf, fb, (size_t)fig_len);
        return loc_lit_bytes(buf, fig_len);
    }
    return prepare_loc(val);
}

static void insp_store(const char *val, int off, int fig_len) {
    if (!val) {
        T("    sw $zero, _RT_IP+%d\n", off + 4);
        return;
    }
    Loc l = insp_operand(val, fig_len);
    load_loc(&l, "$a0", "$a1");
    T("    sw $a0, _RT_IP+%d\n    sw $a1, _RT_IP+%d\n", off, off + 4);
}

static void insp_delims_emit(void) {
    insp_store(insp_before, 20, 1);
    insp_store(insp_after, 28, 1);
    free(insp_before); insp_before = NULL;
    free(insp_after); insp_after = NULL;
}

static int static_len(const char *val) {
    if (figurative_byte(val) >= 0) return 1;
    if (is_quoted(val)) {
        char buf[1024];
        return unquote(val, buf, sizeof(buf));
    }
    int i = ref_item(val);
    return i >= 0 ? items[i].size : 1;
}

void cg_inspect_tally(const char *counter, int mode, const char *pattern) {
    T("    li $t0, %d\n    sw $t0, _RT_IP+8\n", mode);
    if (pattern) insp_store(pattern, 12, 1);
    insp_delims_emit();
    call_rt("_insp_tally");
    T("    sw $v0, _RT_TMPI\n");
    Node *n = node_bin('+', node_leaf(counter), node_leaf("\x01"));
    int s = emit_num(n);
    node_free(n);
    emit_store_num(counter, s, false, false, -1);
}

void cg_inspect_replace(int mode, const char *pattern, const char *by) {
    T("    li $t0, %d\n    sw $t0, _RT_IP+8\n", mode);
    int plen = pattern ? static_len(pattern) : 1;
    if (pattern) insp_store(pattern, 12, 1);
    insp_store(by, 36, plen);
    insp_delims_emit();
    call_rt("_insp_replace");
}

void cg_inspect_convert(const char *from, const char *to) {
    int flen = static_len(from);
    insp_store(from, 12, 1);
    insp_store(to, 36, flen);
    insp_delims_emit();
    call_rt("_insp_convert");
}

void cg_inspect_end(void) {
    free(insp_before); insp_before = NULL;
    free(insp_after); insp_after = NULL;
}

/* ------------------------------------------------------------------ */
/* UNSTRING                                                           */
/* ------------------------------------------------------------------ */

static CodeBuf unstr_buf;
static int unstr_tables = 0;
static int unstr_count = 0;
static char unstr_txt[2048];

void cg_unstring_begin(const char *src) {
    Loc s = prepare_loc(src);
    load_loc(&s, "$a0", "$a1");
    T("    sw $a0, _RT_USRC\n    sw $a1, _RT_ULEN\n    sw $zero, _RT_UPTR\n");
    unstr_count = 0;
    unstr_txt[0] = '\0';
}

static char *unstr_addrs[64];

void cg_unstring_delim(const char *val, bool all) {
    Loc l = insp_operand(val, 1);
    if (l.stack) {
        cg_error("UNSTRING delimiter %s must not be subscripted", val);
        T("    addiu $sp, $sp, 8\n");
        return;
    }
    if (unstr_count >= 64) {
        cg_error("too many UNSTRING delimiters");
        return;
    }
    size_t n = strlen(unstr_txt);
    snprintf(unstr_txt + n, sizeof(unstr_txt) - n, ", 0, %d, %d", l.len, all ? 1 : 0);
    unstr_addrs[unstr_count] = xstrdup(l.addr);
    unstr_count++;
}

void cg_unstring_into(const char *dst_list) {
    int t = unstr_tables++;
    cb_appendf(&unstr_buf, "_UD%d: .word %d%s\n", t, unstr_count, unstr_txt);
    for (int i = 0; i < unstr_count; i++) {
        T("    la $t0, %s\n    sw $t0, _UD%d+%d\n", unstr_addrs[i], t, 4 + 12 * i);
        free(unstr_addrs[i]);
    }
    int end = new_label();
    const char *cur = dst_list;
    const char *d;
    while ((d = list_next(&cur)) != NULL) {
        char dst[1024];
        snprintf(dst, sizeof(dst), "%s", d);
        T("    lw $a0, _RT_USRC\n    lw $a1, _RT_ULEN\n    la $a2, _UD%d\n", t);
        call_rt("_unstr_next");
        T("    bltz $v1, _L%d\n", end);
        Loc s = loc_from_regs("$v0", "$v1");
        move_loc_to(s, dst);
    }
    T("_L%d:\n", end);
}

/* ------------------------------------------------------------------ */
/* CALL                                                               */
/* ------------------------------------------------------------------ */

#define MAX_CALL_ARGS 32
static char *call_args[MAX_CALL_ARGS];
static bool call_by_value[MAX_CALL_ARGS];
static int call_argc = 0;

void cg_call_arg(const char *val, bool by_value) {
    if (call_argc < MAX_CALL_ARGS) {
        call_args[call_argc] = xstrdup(val);
        call_by_value[call_argc] = by_value;
        call_argc++;
    }
}

static int find_or_queue_program(const char *name) {
    for (int i = 0; i < prog_count; i++)
        if (streq(progs[i].name, name)) return i;
    /* look for NAME.cbl next to the main program */
    const char *mp = progs[0].path;
    char dir[1024] = "";
    const char *slash = strrchr(mp, '/');
    if (slash) snprintf(dir, sizeof(dir), "%.*s/", (int)(slash - mp), mp);
    static const char *exts[] = { ".cbl", ".CBL", ".cob", ".COB", "" };
    char path[1400];
    for (int pass = 0; pass < 2; pass++) {
        char nm[256];
        snprintf(nm, sizeof(nm), "%s", name);
        if (pass == 1) for (char *p = nm; *p; p++) *p = (char)tolower((unsigned char)*p);
        for (int e = 0; e < 5; e++) {
            snprintf(path, sizeof(path), "%s%s%s", dir, nm, exts[e]);
            FILE *fp = fopen(path, "r");
            if (fp) {
                fclose(fp);
                if (prog_count >= MAX_PROGS) return -1;
                Program *p = &progs[prog_count];
                memset(p, 0, sizeof(*p));
                p->path = xstrdup(path);
                snprintf(p->name, sizeof(p->name), "%s", name);
                p->is_sub = true;
                return prog_count++;
            }
        }
    }
    return -1;
}

void cg_call(const char *name) {
    char nm[256];
    if (is_quoted(name)) unquote(name, nm, sizeof(nm));
    else {
        cg_error("CALL with a dynamic program name (%s) is not supported", name);
        call_argc = 0;
        return;
    }
    for (char *p = nm; *p; p++) *p = (char)toupper((unsigned char)*p);
    int pg = find_or_queue_program(nm);

    for (int i = 0; i < call_argc; i++) {
        if (!call_by_value[i]) {
            Loc l = prepare_loc(call_args[i]);
            load_loc(&l, "$t0", NULL);
            T("    sw $t0, _RT_ARGS+%d\n", 4 * i);
        }
        free(call_args[i]);
    }
    int argc = call_argc;
    call_argc = 0;
    if (pg < 0 || pg == cur_prog) {
        if (pg == cur_prog) cg_error("recursive CALL of %s is not supported", nm);
        char msg[300];
        snprintf(msg, sizeof(msg), "libcob: error: module '%s' not found\n", nm);
        display_text(msg, (int)strlen(msg));
        T("    li $a0, 1\n    li $v0, 17\n    syscall\n");
        return;
    }
    T("    li $a0, %d\n    jal PG%d    # CALL %s\n", argc, pg, nm);
}

/* ------------------------------------------------------------------ */
/* SCREEN SECTION (emulated sequentially on the console)              */
/* ------------------------------------------------------------------ */

#define MAX_SCREEN_ITEMS 512

typedef struct {
    char *screen;
    int prog;
    int line;
    char *literal;
    char *from_field;
    char *to_field;
} ScreenItem;

static ScreenItem screen_items[MAX_SCREEN_ITEMS];
static int screen_item_count = 0;
static char *current_screen = NULL;

void cg_screen_begin(const char *name) {
    free(current_screen);
    current_screen = xstrdup(name);
}

void cg_screen_item(int line, const char *literal, const char *from_field, const char *to_field) {
    if (!current_screen) return;
    if (screen_item_count >= MAX_SCREEN_ITEMS) {
        cg_error("too many SCREEN SECTION items");
        return;
    }
    ScreenItem *it = &screen_items[screen_item_count++];
    it->screen = xstrdup(current_screen);
    it->prog = cur_prog;
    it->line = line;
    it->literal = xstrdup(literal);
    it->from_field = xstrdup(from_field);
    it->to_field = xstrdup(to_field);
}

static bool is_screen_name(const char *name) {
    Symbol *s = sem_lookup(name);
    return s && s->kind == SYM_SCREEN;
}

static void emit_display_screen(const char *name) {
    int prev_line = -1;
    for (int i = 0; i < screen_item_count; i++) {
        ScreenItem *it = &screen_items[i];
        if (it->prog != cur_prog || !streq(it->screen, name)) continue;
        if (!it->literal && !it->from_field) continue;
        if (it->line > 0) {
            if (prev_line != -1 && it->line != prev_line) cg_display_newline();
            prev_line = it->line;
        }
        emit_display_value(it->literal ? it->literal : it->from_field);
    }
}

static void emit_accept_screen(const char *name) {
    for (int i = 0; i < screen_item_count; i++) {
        ScreenItem *it = &screen_items[i];
        if (it->prog == cur_prog && streq(it->screen, name) && it->to_field)
            cg_accept(it->to_field);
    }
}

static void free_screens(void) {
    for (int i = 0; i < screen_item_count; i++) {
        free(screen_items[i].screen);
        free(screen_items[i].literal);
        free(screen_items[i].from_field);
        free(screen_items[i].to_field);
    }
    screen_item_count = 0;
    free(current_screen);
    current_screen = NULL;
}

/* ------------------------------------------------------------------ */
/* programs                                                           */
/* ------------------------------------------------------------------ */

void cg_init(void) {
    cb_init(&text_buf);
    cb_init(&data_buf);
    cb_init(&init_buf);
    cb_init(&sort_buf);
    cb_init(&unstr_buf);
    memset(rt_used, 0, sizeof(rt_used));
    cg_errors = 0;
    prog_count = 0;
    cur_prog = -1;
    sub_cursor = 1;
}

static void reset_program_state(void) {
    cur_section = CG_SEC_WORKING;
    cur_fd = -1;
    level_top = 0;
    last_data_item = -1;
    cur_para = -1;
    cur_section_para = -1;
    loop_top = if_top = eval_top = search_top = exc_top = expr_top = 0;
    pend_count = 0;
    pend_active = false;
    last_exc_word = -1;
    call_argc = 0;
    cond_reset();
}

void cg_begin_program(const char *source_path, bool is_subprogram) {
    int p = -1;
    if (is_subprogram) {
        for (int i = 1; i < prog_count; i++)
            if (strcmp(progs[i].path, source_path) == 0) p = i;
    }
    if (p < 0) {
        p = prog_count++;
        memset(&progs[p], 0, sizeof(progs[p]));
        progs[p].path = xstrdup(source_path);
        const char *b = strrchr(source_path, '/');
        snprintf(progs[p].name, sizeof(progs[p].name), "%s", b ? b + 1 : source_path);
        char *dot = strrchr(progs[p].name, '.');
        if (dot) *dot = '\0';
        progs[p].is_sub = is_subprogram;
    }
    cur_prog = p;
    progs[p].item_first = progs[p].item_last = item_count;
    progs[p].file_first = progs[p].file_last = file_count;
    progs[p].text_mark = text_buf.len;
    progs[p].data_mark = data_buf.len;
    reset_program_state();

    /* special register RETURN-CODE (one for the whole run unit) */
    int rc = add_item();
    snprintf(items[rc].name, sizeof(items[rc].name), "RETURN-CODE");
    items[rc].level = 77;
    items[rc].cat = CAT_NUM;
    items[rc].digits = 9;
    items[rc].sign = true;
    items[rc].size = 9;
    if (p > 0) {
        for (int i = 0; i < item_count; i++)
            if (items[i].prog == 0 && streq(items[i].name, "RETURN-CODE")) { items[rc].redefines = i; break; }
    }
    progs[p].item_last = item_count;

    if (!is_subprogram) T("main:\n");
}

void cg_end_program(void) {
    compute_layout(cur_prog);
    if (!progs[cur_prog].proc_started) cg_procedure_start();
    close_current_section();
    if (progs[cur_prog].is_sub) emit_goback_sub();
    else cg_stop_run();
    progs[cur_prog].compiled = true;
}

void cg_abort_program(void) {
    text_buf.len = progs[cur_prog].text_mark;
    text_buf.data[text_buf.len] = '\0';
    data_buf.len = progs[cur_prog].data_mark;
    data_buf.data[data_buf.len] = '\0';
    progs[cur_prog].failed = true;
}

const char *cg_next_subprogram(void) {
    while (sub_cursor < prog_count) {
        Program *p = &progs[sub_cursor++];
        if (!p->compiled && !p->failed) return p->path;
    }
    return NULL;
}

void cg_free(void) {
    cb_free(&text_buf);
    cb_free(&data_buf);
    cb_free(&init_buf);
    cb_free(&sort_buf);
    cb_free(&unstr_buf);
    free_screens();
    for (int i = 0; i < item_count; i++) {
        free(items[i].pic);
        for (int k = 0; k < items[i].nvalues; k++) {
            free(items[i].values[k]);
            free(items[i].thru[k]);
        }
        free(items[i].values);
        free(items[i].thru);
    }
    free(items);
    items = NULL;
    item_count = item_cap = 0;
    for (int i = 0; i < file_count; i++) {
        free(files[i].assign);
        free(files[i].status);
    }
    file_count = 0;
    for (int i = 0; i < lit_count; i++) free(lits[i].bytes);
    free(lits);
    lits = NULL;
    lit_count = lit_cap = 0;
    free(consts);
    consts = NULL;
    const_count = const_cap = 0;
    for (int i = 0; i < word_count; i++) free(word_init[i]);
    free(word_init);
    word_init = NULL;
    word_count = word_cap = 0;
    for (int i = 0; i < prog_count; i++) {
        free(progs[i].path);
        free(progs[i].using_list);
    }
    prog_count = 0;
    free(insp_before); insp_before = NULL;
    free(insp_after); insp_after = NULL;
}

/* ------------------------------------------------------------------ */
/* output                                                             */
/* ------------------------------------------------------------------ */

static void emit_files_data(void) {
    for (int i = 0; i < file_count; i++) {
        FileDef *f = &files[i];
        if (progs[f->prog].failed) continue;
        char name[512];
        if (f->assign && is_quoted(f->assign)) unquote(f->assign, name, sizeof(name));
        else snprintf(name, sizeof(name), "%s", f->assign ? f->assign : f->name);
        D("FN%d: .asciiz \"%s\"\n", i, f->name);
        if (f->assign && !is_quoted(f->assign)) {
            /* data item name (resolved at OPEN) or external name */
            D("FP%d: .asciiz \"%s\"\n    .space %d\n", i, name, 256);
        } else {
            D("FP%d: .asciiz \"%s\"\n", i, name);
        }
        D(".align 2\nFB%d: .space 512\n", i);
        D("F%d: .word -1, 0, 0, 0, %d, FB%d, FP%d, ", i, f->org == CG_ORG_LINE ? 0 : 1, i, i);
        if (f->record >= 0) D("R%d, %d\n", items[f->record].storage, f->rec_size);
        else D("0, 0\n");
    }
}

static void emit_runtime_data(FILE *fp) {
    fputs(rt_data, fp);
    fprintf(fp, "_RT_DECPT: .byte '%c'\n", (prog_count > 0 && progs[0].decimal_comma) ? ',' : '.');
    fputs("_NL: .asciiz \"\\n\"\n", fp);
    fputs("_RT_ERRMSG1: .asciiz \"libcob: error: file status \"\n", fp);
    fputs("_RT_ERRMSG2: .asciiz \" for file \"\n", fp);
    fputs(".align 2\n", fp);
    /* local time offset and fixed date (COBOLC_DATE="YYYYMMDDhhmmsscc" for tests) */
    time_t now = time(NULL);
    struct tm lt = *localtime(&now), gt = *gmtime(&now);
    long off = (long)difftime(mktime(&lt), mktime(&gt));
    if (lt.tm_isdst > 0) off += 3600;
    fprintf(fp, "_RT_TZOFF: .word %ld\n", off);
    const char *fx = getenv("COBOLC_DATE");
    int y = 0, mo = 0, d = 0, h = 0, mi = 0, s = 0, cc = 0;
    if (fx && strlen(fx) >= 8 && sscanf(fx, "%4d%2d%2d%2d%2d%2d%2d", &y, &mo, &d, &h, &mi, &s, &cc) >= 3) {
        struct tm t;
        memset(&t, 0, sizeof(t));
        t.tm_year = y - 1900;
        t.tm_mon = mo - 1;
        t.tm_mday = d;
        t.tm_hour = 12;
        mktime(&t);
        int dow = t.tm_wday == 0 ? 7 : t.tm_wday;
        fprintf(fp, "_RT_FIXDT: .word %d, %d, %d, %d, %d, %d, %d, %d, %d\n", y, mo, d, h, mi, s, cc, dow,
                t.tm_yday + 1);
    } else {
        fprintf(fp, "_RT_FIXDT: .word 0, 0, 0, 0, 0, 0, 0, 0, 0\n");
    }
    fprintf(fp, "_RT_ARGS: .space %d\n", 4 * MAX_CALL_ARGS);
    fprintf(fp, "_RT_TMPI: .word 0\n_RT_USRC: .word 0\n_RT_ULEN: .word 0\n");
}

int cg_write_file(const char *filename) {
    if (cg_errors > 0) return -1;

    /* stubs for subprograms that could not be compiled */
    for (int i = 1; i < prog_count; i++) {
        if (progs[i].compiled) continue;
        T("\nPG%d:    # %s (not available)\n", i, progs[i].name);
        char msg[300];
        int save = cur_prog;
        cur_prog = 0;
        snprintf(msg, sizeof(msg), "libcob: error: module '%s' not found\n", progs[i].name);
        display_text(msg, (int)strlen(msg));
        cur_prog = save;
        T("    li $a0, 1\n    li $v0, 17\n    syscall\n");
    }
    use_rt("_pend");

    FILE *fp = fopen(filename, "w");
    if (!fp) {
        perror("Codegen: cannot create output file");
        return -1;
    }

    data_buf.len = 0;
    data_buf.data[0] = '\0';
    for (int p = 0; p < prog_count; p++) {
        if (!progs[p].compiled) continue;
        int save = cur_prog;
        cur_prog = p;
        emit_program_data(p);
        cur_prog = save;
    }
    emit_files_data();

    fputs(".data\n", fp);
    emit_runtime_data(fp);
    fputs(".align 3\n", fp);
    for (int i = 0; i < const_count; i++) fprintf(fp, "K%d: .double %.17g\n", i, consts[i]);
    fputs(".align 2\n", fp);
    for (int i = 0; i < word_count; i++) fprintf(fp, "W%d: .word %s\n", i, word_init[i]);
    for (int i = 0; i < FN_BUFS; i++) fprintf(fp, "_FB%d: .space %d\n", i, FN_BUF_SIZE);
    fputs(".align 2\n", fp);
    fputs(sort_buf.data, fp);
    fputs(unstr_buf.data, fp);
    fputs(data_buf.data, fp);
    for (int i = 0; i < lit_count; i++) {
        fprintf(fp, "LT%d:\n", i);
        CodeBuf b;
        cb_init(&b);
        emit_bytes(&b, (unsigned char *)lits[i].bytes, lits[i].len + 1);
        fputs(b.data, fp);
        cb_free(&b);
    }
    fputs(init_buf.data, fp);

    fputs("\n.text\n.globl main\n", fp);
    fputs(text_buf.data, fp);
    fputs("\n# ===== runtime =====\n", fp);
    for (int i = 0; rt_routines[i].name; i++)
        if (rt_used[i]) fputs(rt_routines[i].code, fp);

    fclose(fp);
    return 0;
}
