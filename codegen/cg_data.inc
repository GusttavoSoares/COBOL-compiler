/* cg_data.inc - programs, data items, PICTURE analysis, layout, initial values */

/* ------------------------------------------------------------------ */
/* programs                                                           */
/* ------------------------------------------------------------------ */

#define MAX_PROGS 64

typedef struct {
    char *path;
    char name[64];
    bool is_sub;
    bool compiled;
    bool failed;
    bool decimal_comma;
    int item_first, item_last;     /* item range of this program */
    int file_first, file_last;
    char *using_list;              /* PROCEDURE DIVISION USING */
    bool laid_out;
    bool proc_started;
    size_t text_mark, data_mark;   /* buffer sizes before the program (rollback) */
} Program;

static Program progs[MAX_PROGS];
static int prog_count = 0;
static int cur_prog = -1;
static int sub_cursor = 1;

/* ------------------------------------------------------------------ */
/* data items                                                         */
/* ------------------------------------------------------------------ */

enum { CAT_GROUP, CAT_ALNUM, CAT_NUM, CAT_NEDIT, CAT_COND };

#define EDIT_MAX 260

typedef struct {
    char name[64];          /* upper case; "" for FILLER / unnamed */
    int level;
    int prog;
    int section;
    int file;               /* file of a FILE SECTION record, or -1 */
    int parent;
    int redefines;
    int cat;
    int usage;
    bool has_occurs;
    int occurs;
    int size;               /* bytes of one occurrence */
    int offset;             /* offset inside the storage area */
    int digits;
    int scale;
    bool sign;
    bool justified;
    bool blank_zero;
    unsigned char edit[EDIT_MAX];   /* numeric editing program */
    int edit_len;
    int nvalues;
    char **values;
    char **thru;
    bool value_all;
    int index_item;         /* first INDEXED BY index, or -1 */
    int storage;            /* item owning the storage (label R<storage>) */
    int storage_size;       /* for storage owners: bytes reserved */
    bool linkage;           /* in LINKAGE SECTION: addressed through LP<root> */
    int root;
    char *pic;
} Item;

static Item *items = NULL;
static int item_count = 0;
static int item_cap = 0;

static int cur_section = CG_SEC_WORKING;
static int cur_fd = -1;

static int add_item(void) {
    if (item_count == item_cap) {
        item_cap = item_cap ? item_cap * 2 : 256;
        Item *p = realloc(items, sizeof(Item) * (size_t)item_cap);
        if (!p) { fprintf(stderr, "Codegen: out of memory.\n"); exit(EXIT_FAILURE); }
        items = p;
    }
    Item *it = &items[item_count];
    memset(it, 0, sizeof(*it));
    it->prog = cur_prog;
    it->section = cur_section;
    it->file = -1;
    it->parent = -1;
    it->redefines = -1;
    it->occurs = 1;
    it->index_item = -1;
    it->storage = -1;
    it->root = -1;
    return item_count++;
}

static bool is_elementary(int i) {
    return items[i].cat != CAT_GROUP && items[i].cat != CAT_COND;
}

/* ------------------------------------------------------------------ */
/* files                                                              */
/* ------------------------------------------------------------------ */

#define MAX_FILES 128

typedef struct {
    char name[64];
    int prog;
    char *assign;           /* literal file name (quoted) or data item name */
    int org;
    char *status;           /* FILE STATUS item or NULL */
    int record;             /* first record (storage owner), -1 if none */
    int rec_size;
    int sort_keys;          /* SORT key table */
} FileDef;

static FileDef files[MAX_FILES];
static int file_count = 0;

static int find_file(const char *name) {
    for (int i = progs[cur_prog].file_first; i < file_count; i++)
        if (files[i].prog == cur_prog && streq(files[i].name, name)) return i;
    return -1;
}

/* ------------------------------------------------------------------ */
/* PICTURE analysis                                                   */
/* ------------------------------------------------------------------ */

static bool decimal_comma(void) {
    return cur_prog >= 0 && progs[cur_prog].decimal_comma;
}

/* expand "9(3)V9(2)" to "999V99" */
static bool expand_pic(const char *pic, char *out, size_t out_size) {
    size_t n = 0;
    for (const char *p = pic; *p; p++) {
        char c = (char)toupper((unsigned char)*p);
        if (c == '(') {
            int count = atoi(p + 1);
            const char *close = strchr(p, ')');
            if (!close || n == 0 || count <= 0) return false;
            char prev = out[n - 1];
            for (int k = 1; k < count; k++) {
                if (n >= out_size - 1) return false;
                out[n++] = prev;
            }
            p = close;
            continue;
        }
        if (n >= out_size - 1) return false;
        out[n++] = c;
    }
    out[n] = '\0';
    return true;
}

/* edit program ops (see _nedit in runtime_mips.h) */
enum { ED_9 = 1, ED_Z, ED_STAR, ED_FDIG, ED_FFIRST, ED_INS, ED_DP, ED_SIGN, ED_CRDB, ED_LIT };

static void analyze_pic(Item *it, const char *pic) {
    char e[1024];
    if (!expand_pic(pic, e, sizeof(e))) {
        cg_error("invalid PICTURE '%s'", pic);
        it->cat = CAT_ALNUM;
        it->size = 1;
        return;
    }

    bool only_num = true, has_x = false;
    for (char *p = e; *p; p++) {
        if (*p == 'X' || *p == 'A') has_x = true;
        if (*p != '9' && *p != 'S' && *p != 'V' && *p != 'P') only_num = false;
    }

    if (only_num) {
        bool after_v = false;
        it->cat = CAT_NUM;
        for (char *p = e; *p; p++) {
            if (*p == 'S') it->sign = true;
            else if (*p == 'V') after_v = true;
            else if (*p == '9') {
                it->digits++;
                if (after_v) it->scale++;
            }
        }
        if (it->digits == 0) it->digits = 1;
        it->size = it->digits;
        return;
    }

    if (has_x) {
        it->cat = CAT_ALNUM;
        it->size = (int)strlen(e);
        return;
    }

    /* numeric edited */
    it->cat = CAT_NEDIT;
    char dp = decimal_comma() ? ',' : '.';
    int len = (int)strlen(e);

    /* floating insertion symbol: + - $ appearing twice or more before any 9, Z or asterisk */
    char fl = 0;
    for (int i = 0; i < len; i++) {
        char c = e[i];
        if (c == '9' || c == 'Z' || c == '*' || c == dp || c == 'V') break;
        if (c == '+' || c == '-' || c == '$') {
            int count = 0;
            for (int j = i; j < len; j++) {
                if (e[j] == c) count++;
                else if (e[j] != ',' && e[j] != '.' && e[j] != 'B' && e[j] != '0' && e[j] != '/') break;
            }
            if (count >= 2) fl = c;
            break;
        }
    }

    unsigned char *ops = it->edit + 5;
    int npos = 0, digits = 0, scale = 0;
    bool after_dp = false, has9 = false, star = false, first_float = true;
    for (int i = 0; i < len && npos < (EDIT_MAX - 5) / 2; i++) {
        char c = e[i];
        int op = 0;
        char ch = c;
        if (c == 'V') { after_dp = true; continue; }
        if (c == 'S' || c == 'P') continue;
        if ((c == 'C' && e[i + 1] == 'R') || (c == 'D' && e[i + 1] == 'B')) {
            ops[npos * 2] = ED_CRDB; ops[npos * 2 + 1] = (unsigned char)c; npos++;
            ops[npos * 2] = ED_CRDB; ops[npos * 2 + 1] = (unsigned char)e[i + 1]; npos++;
            i++;
            continue;
        }
        if (c == '9') { op = ED_9; has9 = true; digits++; if (after_dp) scale++; }
        else if (c == 'Z') { op = ED_Z; digits++; if (after_dp) scale++; }
        else if (c == '*') { op = ED_STAR; star = true; digits++; if (after_dp) scale++; }
        else if (fl && c == fl) {
            if (first_float) { op = ED_FFIRST; first_float = false; }
            else { op = ED_FDIG; digits++; if (after_dp) scale++; }
        }
        else if (c == dp) { op = ED_DP; after_dp = true; }
        else if (c == '.' || c == ',' || c == '/') op = ED_INS;
        else if (c == 'B') { op = ED_INS; ch = ' '; }
        else if (c == '0') op = ED_INS;
        else if (c == '+' || c == '-') op = ED_SIGN;
        else if (c == '$') op = ED_LIT;
        else op = ED_LIT;
        ops[npos * 2] = (unsigned char)op;
        ops[npos * 2 + 1] = (unsigned char)ch;
        npos++;
    }
    it->edit[0] = (unsigned char)digits;
    it->edit[1] = has9 ? 1 : 0;
    it->edit[2] = star ? 1 : 0;
    it->edit[3] = (unsigned char)fl;
    it->edit[4] = (unsigned char)npos;
    it->edit_len = 5 + npos * 2;
    it->digits = digits;
    it->scale = scale;
    it->size = npos;
    it->sign = true;
}

/* C version of _nedit: edit value (integer at the item's scale) into out */
static void edit_c(const unsigned char *prog, long long v, char *out) {
    int digits = prog[0], has9 = prog[1], star = prog[2], fl = prog[3], npos = prog[4];
    const unsigned char *ops = prog + 5;
    bool neg = v < 0;
    unsigned long long a = neg ? (unsigned long long)(-v) : (unsigned long long)v;
    char dig[64];
    for (int i = digits - 1; i >= 0; i--) { dig[i] = (char)('0' + a % 10); a /= 10; }
    bool zero = true;
    for (int i = 0; i < digits; i++) if (dig[i] != '0') zero = false;
    if (zero) {
        neg = false;
        if (!has9) {
            for (int i = 0; i < npos; i++)
                out[i] = star ? (ops[i * 2] == ED_DP ? (char)ops[i * 2 + 1] : '*') : ' ';
            return;
        }
    }
    int di = 0, last_float = -1;
    bool sig = false, in_float = false;
    for (int i = 0; i < npos; i++) {
        int op = ops[i * 2];
        char ch = (char)ops[i * 2 + 1], o = ' ';
        char d = di < digits ? dig[di] : '0';
        switch (op) {
        case ED_9: in_float = false; sig = true; di++; o = d; break;
        case ED_Z: in_float = false; di++; if (d != '0') sig = true; o = sig ? d : ' '; break;
        case ED_STAR: in_float = false; di++; if (d != '0') sig = true; o = sig ? d : '*'; break;
        case ED_FDIG: di++; if (d != '0') sig = true; if (sig) o = d; else { o = ' '; last_float = i; } break;
        case ED_FFIRST: in_float = true; o = ' '; last_float = i; break;
        case ED_INS:
            if (sig) o = ch;
            else { o = star ? '*' : ' '; if (in_float) last_float = i; }
            break;
        case ED_DP: in_float = false; sig = true; o = ch; break;
        case ED_SIGN: o = neg ? '-' : (ch == '+' ? '+' : ' '); break;
        case ED_CRDB: o = neg ? ch : ' '; break;
        default: o = ch; break;
        }
        out[i] = o;
    }
    if (last_float >= 0) {
        char s = (char)fl;
        if (fl == '-') s = neg ? '-' : ' ';
        else if (fl == '+') s = neg ? '-' : '+';
        out[last_float] = s;
    }
}

/* ------------------------------------------------------------------ */
/* literals                                                           */
/* ------------------------------------------------------------------ */

static bool is_quoted(const char *s) {
    size_t n = s ? strlen(s) : 0;
    return n >= 2 && (s[0] == '"' || s[0] == '\'') && s[n - 1] == s[0];
}

/* contents of a quoted literal (doubled quotes undone); returns length */
static int unquote(const char *s, char *out, int out_size) {
    int n = 0;
    char q = s[0];
    size_t len = strlen(s);
    for (size_t i = 1; i + 1 < len; i++) {
        if (s[i] == q && i + 2 < len && s[i + 1] == q) i++;
        if (n < out_size - 1) out[n++] = s[i];
    }
    out[n] = '\0';
    return n;
}

static bool is_numeric_literal(const char *s) {
    if (!s || !*s) return false;
    const char *p = s;
    if (*p == '-' || *p == '+') p++;
    bool digit = false, dot = false;
    for (; *p; p++) {
        if (isdigit((unsigned char)*p)) digit = true;
        else if (*p == '.' && !dot) dot = true;
        else return false;
    }
    return digit;
}

/* numeric literal -> integer mantissa and scale */
static void parse_numlit(const char *s, long long *mant, int *scale) {
    const char *p = s;
    bool neg = false;
    if (*p == '-') { neg = true; p++; }
    else if (*p == '+') p++;
    long long m = 0;
    int sc = 0;
    bool after = false;
    for (; *p; p++) {
        if (*p == '.') { after = true; continue; }
        if (m < 100000000000000000LL) {
            m = m * 10 + (*p - '0');
            if (after) sc++;
        }
    }
    *mant = neg ? -m : m;
    *scale = sc;
}

/* figurative constants: fill byte, or -1 */
static int figurative_byte(const char *s) {
    if (!s) return -1;
    if (streq(s, "SPACE") || streq(s, "SPACES")) return ' ';
    if (streq(s, "ZERO") || streq(s, "ZEROS") || streq(s, "ZEROES")) return '0';
    if (streq(s, "LOW-VALUE") || streq(s, "LOW-VALUES")) return 0;
    if (streq(s, "HIGH-VALUE") || streq(s, "HIGH-VALUES")) return 255;
    if (streq(s, "QUOTE") || streq(s, "QUOTES")) return '"';
    return -1;
}

static bool is_zero_fig(const char *s) {
    return streq(s, "ZERO") || streq(s, "ZEROS") || streq(s, "ZEROES");
}

/* "text" as a number the way MOVE alphanumeric -> numeric reads it (_aparse,
 * strict mode): spaces anywhere, one leading sign, digits, separators and one
 * decimal point; anything else makes the value 0 (GnuCOBOL 3.x). */
static void aparse_c(const char *txt, int len, char dpc, long long *mant, int *scale) {
    long long m = 0;
    int sc = 0;
    bool neg = false, dp = false;
    int phase = 0;
    char sep = dpc == ',' ? '.' : ',';
    for (int i = 0; i < len; i++) {
        char c = txt[i];
        if (c == ' ') continue;
        if (c == '+' || c == '-') {
            if (phase != 0) goto invalid;
            neg = c == '-';
            phase = 1;
            continue;
        }
        phase = 2;
        if (c == dpc) { if (dp) goto invalid; dp = true; continue; }
        if (c == sep) continue;
        if (c < '0' || c > '9') goto invalid;
        if (m < 100000000000000000LL) { m = m * 10 + (c - '0'); if (dp) sc++; }
    }
    *mant = neg ? -m : m;
    *scale = sc;
    return;
invalid:
    *mant = 0;
    *scale = 0;
}

/* ------------------------------------------------------------------ */
/* data description entries                                           */
/* ------------------------------------------------------------------ */

static int last_data_item = -1;   /* for 88 levels */
static int level_stack[64];
static int level_top = 0;

void cg_set_decimal_comma(void) {
    if (cur_prog >= 0) progs[cur_prog].decimal_comma = true;
}

void cg_section(int kind) {
    cur_section = kind;
    level_top = 0;
    cur_fd = -1;
}

void cg_declare_file(const char *name, const char *assign, int org, const char *status_var) {
    if (file_count >= MAX_FILES) {
        cg_error("too many files");
        return;
    }
    FileDef *f = &files[file_count++];
    memset(f, 0, sizeof(*f));
    snprintf(f->name, sizeof(f->name), "%s", name);
    f->prog = cur_prog;
    f->assign = xstrdup(assign);
    f->org = org;
    f->status = xstrdup(status_var);
    f->record = -1;
    f->sort_keys = -1;
    progs[cur_prog].file_last = file_count;
}

void cg_fd_begin(const char *file_name) {
    cur_fd = find_file(file_name);
    if (cur_fd < 0) cg_error("FD for undeclared file %s", file_name);
    level_top = 0;
}

void cg_fd_end(void) {
    cur_fd = -1;
    level_top = 0;
}

static int find_item_in_prog(const char *name, int below);

void cg_data_item(const DataDecl *d) {
    if (d->level == 66) {
        cg_warning("level 66 (RENAMES) is not supported");
        return;
    }
    int idx = add_item();
    Item *it = &items[idx];
    it->level = d->level;
    if (d->name && !streq(d->name, "FILLER")) {
        snprintf(it->name, sizeof(it->name), "%s", d->name);
        for (char *p = it->name; *p; p++) *p = (char)toupper((unsigned char)*p);
    }
    it->file = cur_fd;
    it->usage = d->usage;
    it->justified = d->justified;
    it->blank_zero = d->blank_zero;
    it->value_all = d->value_all;
    it->pic = xstrdup(d->pic);
    if (d->value_count > 0) {
        it->nvalues = d->value_count;
        it->values = calloc((size_t)d->value_count, sizeof(char *));
        it->thru = calloc((size_t)d->value_count, sizeof(char *));
        for (int i = 0; i < d->value_count; i++) {
            it->values[i] = xstrdup(d->values[i]);
            it->thru[i] = xstrdup(d->thru[i]);
        }
    }
    if (d->occurs > 0) {
        it->has_occurs = true;
        it->occurs = d->occurs;
    }
    it->linkage = cur_section == CG_SEC_LINKAGE;

    /* hierarchy */
    if (d->level == 88) {
        it->cat = CAT_COND;
        it->parent = last_data_item;
        if (last_data_item < 0) cg_error("level 88 %s without a data item", it->name);
        progs[cur_prog].item_last = item_count;
        return;
    }
    int level = d->level;
    if (level == 1 || level == 77) {
        level_top = 0;
        it->parent = -1;
    } else {
        while (level_top > 0 && items[level_stack[level_top - 1]].level >= level) level_top--;
        it->parent = level_top > 0 ? level_stack[level_top - 1] : -1;
    }
    if (level_top < 64) level_stack[level_top++] = idx;
    last_data_item = idx;

    if (d->pic) {
        analyze_pic(it, d->pic);
        if (d->blank_zero && it->cat == CAT_NEDIT) it->edit[1] = 0;
        if (d->blank_zero && it->cat == CAT_NUM) {
            /* BLANK WHEN ZERO on a numeric item makes it numeric edited */
            char p9[64];
            int k = 0;
            for (int i = 0; i < it->digits - it->scale && k < 60; i++) p9[k++] = '9';
            if (it->scale > 0) { p9[k++] = decimal_comma() ? ',' : '.'; }
            for (int i = 0; i < it->scale && k < 62; i++) p9[k++] = '9';
            p9[k] = '\0';
            it->digits = it->scale = 0;
            it->sign = false;
            analyze_pic(it, p9);
            it->edit[1] = 0;
        }
    } else {
        /* no PICTURE: a group (or, without children, an alphanumeric item
           sized by its VALUE; decided by the layout) */
        it->cat = CAT_GROUP;
    }

    if (d->redefines) {
        int r = find_item_in_prog(d->redefines, idx);
        if (r < 0) cg_error("REDEFINES of unknown item %s", d->redefines);
        it->redefines = r;
    }

    /* INDEXED BY: separate binary-like counters (stored as S9(9)) */
    for (int i = 0; i < d->index_count; i++) {
        int x = add_item();
        it = &items[idx];
        Item *xi = &items[x];
        snprintf(xi->name, sizeof(xi->name), "%s", d->index_names[i]);
        for (char *p = xi->name; *p; p++) *p = (char)toupper((unsigned char)*p);
        xi->level = 77;
        xi->cat = CAT_NUM;
        xi->digits = 9;
        xi->sign = true;
        xi->size = 9;
        xi->section = CG_SEC_WORKING;
        xi->linkage = false;
        xi->values = calloc(1, sizeof(char *));
        xi->thru = calloc(1, sizeof(char *));
        xi->values[0] = xstrdup("1");
        xi->nvalues = 1;
        if (it->index_item < 0) it->index_item = x;
    }
    progs[cur_prog].item_last = item_count;
}

/* ------------------------------------------------------------------ */
/* lookup                                                             */
/* ------------------------------------------------------------------ */

static bool item_has_ancestor(int i, int anc) {
    for (int p = items[i].parent; p >= 0; p = items[p].parent)
        if (p == anc) return true;
    return false;
}

static int find_item_in_prog(const char *name, int below) {
    int lim = below >= 0 ? below : item_count;
    for (int i = progs[cur_prog].item_first; i < lim; i++)
        if (items[i].prog == cur_prog && items[i].name[0] && strcasecmp(items[i].name, name) == 0)
            return i;
    return -1;
}

/* name with qualifiers ("A", quals = {"B", "C"} for A OF B OF C) */
static int find_item_qualified(const char *name, char quals[][64], int nquals) {
    int found = -1;
    for (int i = progs[cur_prog].item_first; i < item_count; i++) {
        if (items[i].prog != cur_prog || strcasecmp(items[i].name, name) != 0) continue;
        int p = i;
        bool ok = true;
        for (int q = 0; q < nquals && ok; q++) {
            int a = items[p].parent;
            while (a >= 0 && strcasecmp(items[a].name, quals[q]) != 0) a = items[a].parent;
            if (a < 0) {
                /* a file name qualifies its records */
                int f = items[p].file;
                ok = f >= 0 && streq(files[f].name, quals[q]);
                p = i;
            } else {
                p = a;
            }
        }
        if (ok) {
            if (found < 0) found = i;
        }
    }
    return found;
}

/* ------------------------------------------------------------------ */
/* layout                                                             */
/* ------------------------------------------------------------------ */

static int layout_item(int idx, int offset);

/* children of idx are the following items whose parent is idx */
static int layout_children(int idx, int offset) {
    int pos = offset;
    int end = offset;
    for (int c = idx + 1; c < item_count && items[c].prog == items[idx].prog; c++) {
        if (items[c].parent != idx || items[c].cat == CAT_COND) continue;
        int start = pos;
        if (items[c].redefines >= 0) start = items[items[c].redefines].offset;
        int sz = layout_item(c, start);
        int stop = start + sz * items[c].occurs;
        if (items[c].redefines < 0) pos = stop;
        if (stop > end) end = stop;
        if (pos > end) end = pos;
    }
    return end - offset;
}

static int layout_item(int idx, int offset) {
    Item *it = &items[idx];
    it->offset = offset;
    if (it->cat == CAT_GROUP) {
        int sz = layout_children(idx, offset);
        it = &items[idx];
        if (sz == 0 && it->nvalues > 0) {
            char buf[1024];
            it->cat = CAT_ALNUM;
            sz = is_quoted(it->values[0]) ? unquote(it->values[0], buf, sizeof(buf))
                                          : (int)strlen(it->values[0]);
        }
        it->size = sz > 0 ? sz : 1;
    }
    return items[idx].size;
}

static void compute_layout(int prog) {
    if (progs[prog].laid_out) return;
    progs[prog].laid_out = true;
    for (int i = progs[prog].item_first; i < progs[prog].item_last; i++) {
        Item *it = &items[i];
        if (it->prog != prog || it->parent >= 0 || it->cat == CAT_COND) continue;
        layout_item(i, 0);
        it = &items[i];
        if (it->redefines >= 0) {
            it->storage = items[it->redefines].storage;
        } else if (it->file >= 0 && files[it->file].record >= 0) {
            it->storage = files[it->file].record;
        } else {
            it->storage = i;
            if (it->file >= 0) files[it->file].record = i;
        }
        int total = it->size * it->occurs;
        Item *st = &items[it->storage];
        if (total > st->storage_size) st->storage_size = total;
        if (it->file >= 0 && total > files[it->file].rec_size) files[it->file].rec_size = total;
    }
    /* propagate root / storage / linkage to descendants */
    for (int i = progs[prog].item_first; i < progs[prog].item_last; i++) {
        Item *it = &items[i];
        if (it->prog != prog) continue;
        if (it->parent < 0 && it->cat != CAT_COND) {
            it->root = i;
            continue;
        }
        int p = it->parent;
        if (p < 0) continue;
        it->root = items[p].root;
        it->storage = items[p].storage;
        it->linkage = items[p].linkage;
        it->file = items[p].file;
        if (it->cat == CAT_COND) {
            it->offset = items[p].offset;
            it->size = items[p].size;
        }
    }
}

/* table dimensions of an item, outermost first: item index of each OCCURS level */
static int item_dims(int idx, int *dims) {
    int tmp[16], n = 0;
    for (int p = idx; p >= 0 && n < 16; p = items[p].parent)
        if (items[p].has_occurs) tmp[n++] = p;
    for (int i = 0; i < n; i++) dims[i] = tmp[n - 1 - i];
    return n;
}

/* ------------------------------------------------------------------ */
/* initial values                                                     */
/* ------------------------------------------------------------------ */

/* store an integer value (at the item's scale) as DISPLAY digits */
static void put_digits(unsigned char *dst, int digits, bool sign, long long v) {
    bool neg = v < 0;
    unsigned long long a = neg ? (unsigned long long)(-v) : (unsigned long long)v;
    for (int i = digits - 1; i >= 0; i--) { dst[i] = (unsigned char)('0' + a % 10); a /= 10; }
    if (neg && sign) {
        bool nz = false;
        for (int i = 0; i < digits; i++) if (dst[i] != '0') nz = true;
        if (nz) dst[digits - 1] = (unsigned char)(dst[digits - 1] + 64);
    }
}

static long long rescale(long long m, int from, int to) {
    while (from < to) { m *= 10; from++; }
    while (from > to) { m /= 10; from--; }
    return m;
}

/* default value: spaces, zeros, edited zero */
static void default_value(const Item *it, unsigned char *dst) {
    switch (it->cat) {
    case CAT_NUM: memset(dst, '0', (size_t)it->size); break;
    case CAT_NEDIT: edit_c(it->edit, 0, (char *)dst); break;
    default: memset(dst, ' ', (size_t)it->size); break;
    }
}

/* apply a VALUE (or MOVE of a constant) to an elementary item / group image */
static void apply_value(const Item *it, const char *val, bool all, unsigned char *dst, int size) {
    int fb = figurative_byte(val);
    char buf[1024];
    if (all && !(fb >= 0)) {
        int n = is_quoted(val) ? unquote(val, buf, sizeof(buf)) : (int)strlen(val);
        if (!is_quoted(val)) snprintf(buf, sizeof(buf), "%s", val);
        if (n <= 0) return;
        for (int i = 0; i < size; i++) dst[i] = (unsigned char)buf[i % n];
        return;
    }
    if (fb >= 0) {
        if (fb == '0' && it->cat == CAT_NEDIT) edit_c(it->edit, 0, (char *)dst);
        else memset(dst, fb, (size_t)size);
        return;
    }
    if (it->cat == CAT_NUM || it->cat == CAT_NEDIT) {
        long long m;
        int sc;
        if (is_quoted(val)) {
            int n = unquote(val, buf, sizeof(buf));
            if (it->cat == CAT_NUM) {
                /* alphanumeric literal in a numeric item: GnuCOBOL keeps the bytes */
                memset(dst, '0', (size_t)size);
                int k = n < size ? n : size;
                memcpy(dst + size - k, buf + n - k, (size_t)k);
                return;
            }
            aparse_c(buf, n, decimal_comma() ? ',' : '.', &m, &sc);
        } else if (is_numeric_literal(val)) {
            parse_numlit(val, &m, &sc);
        } else {
            return;
        }
        long long v = rescale(m, sc, it->scale);
        if (it->cat == CAT_NUM) put_digits(dst, it->digits, it->sign, v);
        else edit_c(it->edit, v, (char *)dst);
        return;
    }
    /* alphanumeric / group */
    int n;
    if (is_quoted(val)) n = unquote(val, buf, sizeof(buf));
    else {
        const char *s = val;
        if (*s == '+') s++;
        n = snprintf(buf, sizeof(buf), "%s", s);
    }
    memset(dst, ' ', (size_t)size);
    if (it->justified && n < size) memcpy(dst + size - n, buf, (size_t)n);
    else memcpy(dst, buf, (size_t)(n < size ? n : size));
}

/*
 * Build the image of item idx (all occurrences) at img[off].
 * values: apply VALUE clauses; defaults: apply default values;
 * mask (may be NULL): set to 1 for bytes INITIALIZE changes.
 */
static void init_item(int idx, unsigned char *img, int off, bool values, bool defaults, unsigned char *mask) {
    Item *it = &items[idx];
    for (int occ = 0; occ < it->occurs; occ++) {
        int o = off + occ * it->size;
        bool has_value = values && it->nvalues > 0;
        if (it->cat == CAT_GROUP) {
            if (has_value) apply_value(it, it->values[0], it->value_all, img + o, it->size);
            for (int c = idx + 1; c < item_count && items[c].prog == it->prog; c++) {
                if (items[c].parent != idx || items[c].cat == CAT_COND) continue;
                if (items[c].redefines >= 0) continue;
                init_item(c, img, o + (items[c].offset - it->offset), values, defaults && !has_value, mask);
            }
        } else {
            if (defaults) default_value(it, img + o);
            if (has_value) apply_value(it, it->values[0], it->value_all, img + o, it->size);
            if (mask && it->name[0]) memset(mask + o, 1, (size_t)it->size);
        }
    }
}

/* emit bytes as .byte/.ascii directives (run-length for repeated bytes) */
static void emit_bytes(CodeBuf *b, const unsigned char *img, int n) {
    int i = 0;
    while (i < n) {
        int run = 1;
        while (i + run < n && img[i + run] == img[i]) run++;
        if (run >= 4) {
            cb_appendf(b, "    .byte %d:%d\n", (signed char)img[i], run);
            i += run;
            continue;
        }
        /* printable stretch */
        int j = i;
        while (j < n && img[j] >= 32 && img[j] < 127 && img[j] != '"' && img[j] != '\\' && j - i < 64) {
            int r = 1;
            while (j + r < n && img[j + r] == img[j]) r++;
            if (r >= 4) break;
            j++;
        }
        if (j > i) {
            cb_appendf(b, "    .ascii \"");
            for (int k = i; k < j; k++) cb_appendf(b, "%c", img[k]);
            cb_appendf(b, "\"\n");
            i = j;
        } else {
            cb_appendf(b, "    .byte %d\n", (signed char)img[i]);
            i++;
        }
    }
}

static void emit_program_data(int prog) {
    for (int i = progs[prog].item_first; i < progs[prog].item_last; i++) {
        Item *it = &items[i];
        if (it->prog != prog || it->parent >= 0 || it->cat == CAT_COND) continue;
        if (it->linkage) {
            if (prog == 0) {
                /* main program with USING (a subprogram run on its own): nobody
                 * passes the parameters, so give them storage of their own,
                 * initialized like WORKING-STORAGE without VALUEs */
                int size = it->storage_size > 0 ? it->storage_size : (it->size > 0 ? it->size : 1);
                unsigned char *img = malloc((size_t)size);
                memset(img, ' ', (size_t)size);
                init_item(i, img, 0, true, true, NULL);
                D("R%d:    # LINKAGE %s (own storage: run as main program)\n", i, it->name);
                emit_bytes(&data_buf, img, size);
                free(img);
                D(".align 2\nLP%d: .word R%d\n", i, i);
                continue;
            }
            D(".align 2\nLP%d: .word 0    # LINKAGE %s\n", i, it->name);
            continue;
        }
        if (it->storage != i) continue;
        int size = it->storage_size > 0 ? it->storage_size : 1;
        unsigned char *img = malloc((size_t)size);
        memset(img, ' ', (size_t)size);
        init_item(i, img, 0, it->file < 0, true, NULL);
        D("R%d:    # %s\n", i, it->name[0] ? it->name : "FILLER");
        emit_bytes(&data_buf, img, size);
        free(img);
    }
    for (int i = progs[prog].item_first; i < progs[prog].item_last; i++) {
        Item *it = &items[i];
        if (it->prog == prog && it->cat == CAT_NEDIT && it->edit_len > 0) {
            D("E%d:", i);
            for (int k = 0; k < it->edit_len; k++) D("%s%d", k ? ", " : " .byte ", it->edit[k]);
            D("\n");
        }
    }
}
