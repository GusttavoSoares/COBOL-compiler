#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <ctype.h>
#include <stdbool.h>
#include "lexer.h"
#include "../parser/parser.tab.h"

#define KW(word, id) { word, word, id }

typedef struct {
    const char *lexeme;
    const char *category;
    int token_id;
} TokenEntry;

static const TokenEntry keyword_table[] = {
    KW("IDENTIFICATION", IDENTIFICATION), KW("ENVIRONMENT", ENVIRONMENT),
    KW("DATA", DATA), KW("PROCEDURE", PROCEDURE),
    KW("DIVISION", DIVISION), KW("SECTION", SECTION),
    KW("PROGRAM-ID", PROGRAM_ID), KW("CONFIGURATION", CONFIGURATION),
    KW("INPUT-OUTPUT", INPUT_OUTPUT), { "FILE", "FILE", FILE_TOKEN },
    KW("WORKING-STORAGE", WORKING_STORAGE), KW("LOCAL-STORAGE", LOCAL_STORAGE),
    KW("LINKAGE", LINKAGE), KW("SCREEN", SCREEN),
    KW("BLANK", BLANK),
    KW("SOURCE-COMPUTER", SOURCE_COMPUTER), KW("OBJECT-COMPUTER", OBJECT_COMPUTER),
    KW("SPECIAL-NAMES", SPECIAL_NAMES), KW("DECIMAL-POINT", DECIMAL_POINT),
    KW("FILE-CONTROL", FILE_CONTROL), { "I-O-CONTROL", "I-O-CONTROL", IO_CONTROL },
    KW("LINE", LINE), KW("SEQUENTIAL", SEQUENTIAL),
    KW("SELECT", SELECT), KW("ASSIGN", ASSIGN),
    KW("END", END), KW("END-READ", END_READ), KW("PROGRAM", PROGRAM),
    KW("PIC", PIC), KW("PICTURE", PICTURE), KW("COMP", COMP),
    KW("REDEFINES", REDEFINES), KW("THRU", THRU), { "THROUGH", "THRU", THRU },
    KW("USAGE", USAGE),
    { "COMP-1", "COMP", COMP }, { "COMP-2", "COMP", COMP },
    { "COMP-3", "COMP", COMP }, { "COMP-4", "COMP", COMP },
    { "COMP-5", "COMP", COMP }, { "BINARY", "COMP", COMP },
    { "PACKED-DECIMAL", "COMP", COMP },
    KW("VALUE", VALUE), KW("VALUES", VALUES),
    KW("ZERO", ZERO), KW("ZEROS", ZEROS), KW("ZEROES", ZEROES),
    KW("SPACE", SPACE), KW("SPACES", SPACES),
    KW("DISPLAY", DISPLAY), KW("ACCEPT", ACCEPT), KW("MOVE", MOVE), KW("TO", TO),
    KW("PERFORM", PERFORM), KW("VARYING", VARYING), KW("FROM", FROM), KW("BY", BY),
    KW("UNTIL", UNTIL), KW("TIMES", TIMES), { "END-PERFORM", "END-PERFORM", END_PERFORM },
    KW("IF", IF), KW("THEN", THEN), KW("ELSE", ELSE), { "END-IF", "END-IF", END_IF },
    KW("ADD", ADD), KW("SUBTRACT", SUBTRACT), KW("MULTIPLY", MULTIPLY),
    KW("DIVIDE", DIVIDE), KW("COMPUTE", COMPUTE), KW("GIVING", GIVING),
    KW("STOP", STOP), KW("RUN", RUN), KW("GOBACK", GOBACK),
    { "EXIT", "EXIT", EXIT_TOKEN }, KW("CONTINUE", CONTINUE), KW("GO", GO),
    KW("INITIALIZE", INITIALIZE), KW("CALL", CALL), KW("USING", USING),
    KW("COPY", COPY), KW("LENGTH", LENGTH), KW("OF", OF),
    KW("REMAINDER", REMAINDER), KW("ON", ON), KW("SIZE", SIZE), KW("ERROR", ERROR),
    KW("FUNCTION", FUNCTION), KW("OR", OR), KW("AND", AND),
    KW("OCCURS", OCCURS), KW("INDEXED", INDEXED), KW("COMMA", COMMA),
    KW("SET", SET), KW("SEARCH", SEARCH), KW("AT", AT), KW("WHEN", WHEN),
    { "END-SEARCH", "END-SEARCH", END_SEARCH },
    KW("INSPECT", INSPECT), KW("TALLYING", TALLYING), KW("CHARACTERS", CHARACTERS),
    KW("ALL", ALL), KW("BEFORE", BEFORE), KW("AFTER", AFTER),
    KW("INITIAL", INITIAL), KW("LEADING", LEADING), KW("REPLACING", REPLACING),
    KW("FIRST", FIRST), KW("CONVERTING", CONVERTING), KW("FOR", FOR),
    KW("FD", FD), KW("OPEN", OPEN), KW("INPUT", INPUT), KW("OUTPUT", OUTPUT),
    KW("EXTEND", EXTEND), KW("IO", IO), { "I-O", "IO", IO },
    KW("CLOSE", CLOSE), KW("WRITE", WRITE), KW("READ", READ), KW("REWRITE", REWRITE),
    KW("ORGANIZATION", ORGANIZATION), KW("ACCESS", ACCESS), KW("MODE", MODE),
    KW("DYNAMIC", DYNAMIC), KW("RECORD", RECORD), KW("KEY", KEY),
    KW("ALTERNATE", ALTERNATE), KW("STATUS", STATUS), KW("IS", IS),
    KW("BLOCK", BLOCK), KW("CONTAINS", CONTAINS), KW("RECORDS", RECORDS),
    KW("INTO", INTO), KW("START", START), KW("INVALID", INVALID), KW("NOT", NOT),
    KW("WITH", WITH), KW("NO", NO), KW("ADVANCING", ADVANCING),
    KW("EVALUATE", EVALUATE), KW("OTHER", OTHER),
    { "END-EVALUATE", "END-EVALUATE", END_EVALUATE },
    KW("EQUAL", EQUAL), KW("LESS", LESS), KW("GREATER", GREATER), KW("THAN", THAN),
    { "ALPHANUMERIC", "ALPHANUMERIC_KW", ALPHANUMERIC_KW },
    { "NUMERIC", "NUMERIC_KW", NUMERIC_KW },
    { "TRUE", "TRUE_KW", TRUE_KW }, { "FALSE", "FALSE_KW", FALSE_KW },
    KW("ASCENDING", ASCENDING), KW("DESCENDING", DESCENDING),
    KW("DUPLICATES", DUPLICATES), KW("ALTER", ALTER),
    KW("PROCEED", PROCEED), KW("UNSTRING", UNSTRING),
    KW("DELIMITED", DELIMITED), { "END-UNSTRING", "END-UNSTRING", END_UNSTRING },
    KW("CRT", CRT), KW("CURSOR", CURSOR),
    { "END-WRITE", "END-WRITE", END_WRITE },
    { "END-START", "END-START", END_START },
    KW("ROUNDED", ROUNDED),
    KW("COLUMN", COLUMN), { "COL", "COLUMN", COLUMN },
    KW("CORRESPONDING", CORRESPONDING),
    { "CORR", "CORRESPONDING", CORRESPONDING },
    KW("SD", SD),
    KW("SORT", SORT),
    KW("USING", USING),
    KW("GIVING", GIVING),
    { NULL, NULL, 0 }
};

static const TokenEntry operator_table[] = {
    { "=",  "EQUAL",          EQUAL },
    { "<",  "LESS",           LESS },
    { "<=", "EQUALORLESS",    EQUALORLESS },
    { ">=", "EQUALORGREATER", EQUALORGREATER },
    { ">",  "GREATERTHAN",    GREATERTHAN },
    { "(",  "LPARENTHESIS",   LPARENTHESIS },
    { ")",  "RPARENTHESIS",   RPARENTHESIS },
    { ".",  "DOT",            DOT },
    { ":",  "COLON",          COLON },
    { ",",  "COMMA",          COMMA },
    { "+",  "PLUS",           PLUS },
    { "-",  "MINUS",          MINUS },
    { "**", "POWER",          POWER },
    { "*",  "MULTIPLY_OP",    MULTIPLY_OP },
    { "/",  "DIVIDE_OP",      DIVIDE_OP },
    { NULL, NULL, 0 }
};

static const char *comment_entries[] = {
    "AUTHOR", "INSTALLATION", "DATE-WRITTEN", "DATE-COMPILED", "SECURITY", "REMARKS",
    NULL
};

struct TokenList tokens = { NULL, 0, 0 };
size_t currentToken = 0;

/* set by "DECIMAL-POINT IS COMMA": then "1,5" is a numeric literal */
static bool decimal_comma = false;

static void exit_nomem(void) {
    fprintf(stderr, "Error: out of memory.\n");
    exit(EXIT_FAILURE);
}

static char *safe_strdup(const char *str) {
    char *copy = strdup(str);
    if (!copy) exit_nomem();
    return copy;
}

static const TokenEntry *find_keyword(const char *lexeme) {
    for (int i = 0; keyword_table[i].lexeme != NULL; i++) {
        if (strcasecmp(lexeme, keyword_table[i].lexeme) == 0)
            return &keyword_table[i];
    }
    return NULL;
}

static const TokenEntry *find_operator(const char *lexeme) {
    for (int i = 0; operator_table[i].lexeme != NULL; i++) {
        if (strcmp(lexeme, operator_table[i].lexeme) == 0)
            return &operator_table[i];
    }
    return NULL;
}

static int lookup_category_token(const char *category) {
    for (int i = 0; keyword_table[i].category != NULL; i++) {
        if (strcmp(category, keyword_table[i].category) == 0)
            return keyword_table[i].token_id;
    }
    for (int i = 0; operator_table[i].category != NULL; i++) {
        if (strcmp(category, operator_table[i].category) == 0)
            return operator_table[i].token_id;
    }
    return YYUNDEF;
}

static bool is_paragraph_name(struct Token t, bool in_proc_div) {
    if (in_proc_div && t.column >= 8 && t.column <= 11 && currentToken < tokens.length) {
        const char *next = tokens.items[currentToken].tokencategory;
        if (strcmp(next, "DOT") == 0 || strcmp(next, "SECTION") == 0)
            return true;
    }

    if (currentToken >= 2 &&
        strcmp(tokens.items[currentToken - 2].tokencategory, "PERFORM") == 0) {
        return true;
    }

    if (currentToken >= 3 &&
        strcmp(tokens.items[currentToken - 2].tokencategory, "TO") == 0 &&
        strcmp(tokens.items[currentToken - 3].tokencategory, "GO") == 0) {
        return true;
    }

    return false;
}

static bool in_proc_div = false;

void lexer_reset(void) {
    currentToken = 0;
    in_proc_div = false;
}

/* NOT in front of AT END / ON SIZE ERROR / INVALID KEY is a separate token, so
   the parser can tell "NOT AT END" from a following condition with one token
   of lookahead */
static int not_exception_token(void) {
    if (currentToken >= tokens.length) return NOT;
    const char *next = tokens.items[currentToken].tokencategory;
    if (strcmp(next, "AT") == 0 || strcmp(next, "END") == 0) return NOT_EXC_AT;
    if (strcmp(next, "ON") == 0 || strcmp(next, "SIZE") == 0) return NOT_EXC_SIZE;
    if (strcmp(next, "INVALID") == 0) return NOT_EXC_INVALID;
    return NOT;
}

int yylex(void) {

    if (currentToken >= tokens.length)
        return 0;

    struct Token t = tokens.items[currentToken++];

    if (strcmp(t.tokencategory, "PROCEDURE") == 0) {
        if (currentToken < tokens.length &&
            strcmp(tokens.items[currentToken].tokencategory, "DIVISION") == 0) {
            in_proc_div = true;
        }
        return PROCEDURE;
    }

    if (strcmp(t.tokencategory, "IDENTIFIER") == 0) {
        yylval.sval = safe_strdup(t.lexeme);
        return is_paragraph_name(t, in_proc_div) ? PARAGRAPH_NAME : IDENTIFIER;
    }

    if (strcmp(t.tokencategory, "NUMERIC") == 0) {
        yylval.sval = safe_strdup(t.lexeme);
        return NUMERIC;
    }

    if (strcmp(t.tokencategory, "ALPHANUMERIC") == 0) {
        yylval.sval = safe_strdup(t.lexeme);
        return ALPHANUMERIC;
    }

    if (strcmp(t.tokencategory, "PIC_STRING") == 0) {
        yylval.sval = safe_strdup(t.lexeme);
        return PIC_STRING;
    }

    if (strcmp(t.tokencategory, "TOK_ERROR") == 0) {
        fprintf(stderr, "Lexical error at line %d, col %d: %s\n", t.line, t.column, t.lexeme);
        return YYUNDEF;
    }

    if (strcmp(t.tokencategory, "NOT") == 0)
        return not_exception_token();

    int token_id = lookup_category_token(t.tokencategory);
    if (token_id == YYUNDEF)
        fprintf(stderr, "Unrecognized token category: %s\n", t.tokencategory);

    return token_id;
}

static bool is_invalid_col7(int ch) {
    if (ch != ' ' && ch != 'd' && ch != 'D' && ch != '*' && ch != '/' && ch != '-') {
        fprintf(stderr, "Invalid character in column 7: %c\n", ch);
        return true;
    }
    return false;
}

static bool is_user_defined_word(const char *lexeme) {
    size_t len = strlen(lexeme);
    bool has_letter = false;

    if (len == 0 || len > 64)
        return false;

    if (lexeme[0] == '-' || lexeme[len - 1] == '-' ||
        lexeme[0] == '_' || lexeme[len - 1] == '_')
        return false;

    for (size_t i = 0; i < len; i++) {
        unsigned char c = (unsigned char)lexeme[i];
        if (isalpha(c))
            has_letter = true;
        else if (!isdigit(c) && c != '-' && c != '_')
            return false;
    }

    return has_letter;
}

static bool is_signed_number(const char *lexeme) {
    return lexeme[0] == '-' || lexeme[0] == '+';
}

static bool is_number(const char *lexeme) {
    int start = is_signed_number(lexeme) ? 1 : 0;
    bool has_dot = false;

    if (lexeme[start] == '\0')
        return false;

    for (int i = start; lexeme[i] != '\0'; i++) {
        if (isdigit((unsigned char)lexeme[i]))
            continue;
        if (lexeme[i] == '.' && !has_dot && lexeme[i + 1] != '\0') {
            has_dot = true;
            continue;
        }
        return false;
    }
    return true;
}

static bool is_alphanumeric_literal(const char *lexeme) {
    size_t len = strlen(lexeme);
    if (len < 2) return false;
    return (lexeme[0] == '"' && lexeme[len - 1] == '"') ||
           (lexeme[0] == '\'' && lexeme[len - 1] == '\'');
}

static bool is_comment_entry(const char *lexeme) {
    for (int i = 0; comment_entries[i] != NULL; i++) {
        if (strcasecmp(lexeme, comment_entries[i]) == 0)
            return true;
    }
    return false;
}

static bool is_delimiter(int ch) {
    return ch == ' ' || ch == '\r' || ch == ',' || ch == '.' ||
           ch == ':' || ch == '*' || ch == '+' || ch == '/' ||
           ch == '(' || ch == ')' || ch == '=' || ch == '<' || ch == '>';
}

void addToken(char *tokencategory, char *lexeme, int line, int column) {
    if (tokens.length == tokens.capacity) {
        size_t new_cap = tokens.capacity == 0 ? 16 : tokens.capacity * 2;
        struct Token *new_items = realloc(tokens.items, new_cap * sizeof(struct Token));
        if (!new_items) exit_nomem();
        tokens.items = new_items;
        tokens.capacity = new_cap;
    }

    tokens.items[tokens.length].tokencategory = tokencategory;
    tokens.items[tokens.length].lexeme = safe_strdup(lexeme);
    tokens.items[tokens.length].line = line;
    tokens.items[tokens.length].column = column;
    tokens.length++;
}

void freeTokens(void) {
    for (size_t i = 0; i < tokens.length; i++)
        free(tokens.items[i].lexeme);
    free(tokens.items);
    tokens.items = NULL;
    tokens.length = 0;
    tokens.capacity = 0;
}

/* COPY copybooks: "COPY NAME." is replaced by the tokens of the copybook,
   searched next to the source file being read and in $COBCPY */
#define MAX_COPY_DEPTH 8
static char source_dirs[MAX_COPY_DEPTH + 1][1024];
static int copy_depth = 0;

static void lex_file(const char *file);

static bool file_exists(const char *path) {
    FILE *fp = fopen(path, "r");
    if (!fp) return false;
    fclose(fp);
    return true;
}

static bool find_in_dir(const char *dir, const char *name, char *out, size_t out_size) {
    static const char *exts[] = { "", ".cpy", ".CPY", ".cob", ".COB", ".cbl", ".CBL", NULL };
    char lower[256];
    size_t n = strlen(name);
    if (n >= sizeof(lower)) return false;
    for (size_t i = 0; i <= n; i++) lower[i] = (char)tolower((unsigned char)name[i]);
    for (int pass = 0; pass < 2; pass++) {
        const char *base = pass == 0 ? name : lower;
        for (int i = 0; exts[i]; i++) {
            snprintf(out, out_size, "%s%s%s", dir, base, exts[i]);
            if (file_exists(out)) return true;
        }
    }
    return false;
}

static bool find_copybook(const char *name, char *out, size_t out_size) {
    if (find_in_dir(source_dirs[copy_depth], name, out, out_size)) return true;
    const char *env = getenv("COBCPY");
    if (!env) return false;
    char dirs[2048];
    snprintf(dirs, sizeof(dirs), "%s", env);
    for (char *d = strtok(dirs, ":"); d; d = strtok(NULL, ":")) {
        char dir[1100];
        snprintf(dir, sizeof(dir), "%s/", d);
        if (find_in_dir(dir, name, out, out_size)) return true;
    }
    return false;
}

static void expand_copy(void) {
    size_t n = tokens.length;
    if (n < 3 || strcmp(tokens.items[n - 3].tokencategory, "COPY") != 0) return;
    struct Token *name_tok = &tokens.items[n - 2];
    bool is_word = strcmp(name_tok->tokencategory, "IDENTIFIER") == 0;
    bool is_lit = strcmp(name_tok->tokencategory, "ALPHANUMERIC") == 0;
    if (!is_word && !is_lit) return;
    if (copy_depth >= MAX_COPY_DEPTH) {
        fprintf(stderr, "COPY nested too deeply: %s\n", name_tok->lexeme);
        return;
    }

    char name[256];
    snprintf(name, sizeof(name), "%s", name_tok->lexeme);
    if (is_lit) {
        size_t len = strlen(name);
        if (len >= 2) {
            memmove(name, name + 1, len - 2);
            name[len - 2] = '\0';
        }
    }

    char path[1400];
    if (!find_copybook(name, path, sizeof(path))) return;

    for (size_t i = n - 3; i < n; i++) free(tokens.items[i].lexeme);
    tokens.length = n - 3;
    lex_file(path);
}

void defineTokenCategory(char *lexeme, int line, int column) {
    const TokenEntry *kw = find_keyword(lexeme);
    if (kw && kw->token_id == DECIMAL_POINT)
        decimal_comma = true;
    if (kw) {
        addToken((char *)kw->category, lexeme, line, column);
        return;
    }

    const TokenEntry *op = find_operator(lexeme);
    if (op) {
        addToken((char *)op->category, lexeme, line, column);
        if (op->token_id == DOT) expand_copy();
        return;
    }

    if (is_user_defined_word(lexeme)) {
        addToken("IDENTIFIER", lexeme, line, column);
    } else if (is_alphanumeric_literal(lexeme)) {
        addToken("ALPHANUMERIC", lexeme, line, column);
    } else if (is_number(lexeme)) {
        if (is_signed_number(lexeme)) {
            addToken(lexeme[0] == '-' ? "MINUS" : "PLUS", lexeme[0] == '-' ? "-" : "+", line, column);
            addToken("NUMERIC", lexeme + 1, line, column + 1);
        } else {
            addToken("NUMERIC", lexeme, line, column);
        }
    } else {
        fprintf(stderr, "Invalid token: %s (line %d)\n", lexeme, line);
        addToken("TOK_ERROR", lexeme, line, column);
    }
}

static void append_char(char *buf, size_t size, int ch, int line, int col, int *start_line, int *start_col) {
    size_t len = strlen(buf);
    if (len == 0) {
        *start_line = line;
        *start_col = col;
    }
    if (len < size - 1) {
        buf[len] = (char)ch;
        buf[len + 1] = '\0';
    } else {
        fprintf(stderr, "Lexeme too long at line %d, col %d\n", *start_line, *start_col);
    }
}

static int skip_to_eol(FILE *fp) {
    int ch;
    while ((ch = fgetc(fp)) != '\n' && ch != EOF) {}
    return ch;
}

static void skip_sequence_area(FILE *fp, int *line) {
    for (int skipped = 0; skipped < 6; skipped++) {
        int ch = fgetc(fp);
        if (ch == EOF) return;
        if (ch == '\n') {
            (*line)++;
            skipped = -1;
        }
    }
}

static void emit_delimiter(FILE *fp, int ch, int line, int *col) {
    if (ch == '*') {
        int next = fgetc(fp);
        if (next == '*') {
            defineTokenCategory("**", line, *col);
            (*col)++;
        } else if (next == '>') {
            if (skip_to_eol(fp) != EOF) ungetc('\n', fp);
        } else {
            defineTokenCategory("*", line, *col);
            if (next != EOF) ungetc(next, fp);
        }
        return;
    }

    if (ch == '<' || ch == '>') {
        int next = fgetc(fp);
        if (next == '=') {
            defineTokenCategory(ch == '<' ? "<=" : ">=", line, *col);
            (*col)++;
        } else {
            char sym[2] = { (char)ch, '\0' };
            defineTokenCategory(sym, line, *col);
            if (next != EOF) ungetc(next, fp);
        }
        return;
    }

    char sym[2] = { (char)ch, '\0' };
    if (ch != ' ' && ch != '\r')
        defineTokenCategory(sym, line, *col);
}

typedef struct {
    FILE *fp;
    int line;
    int col_pos;
    int start_line;
    int start_col;
    char quote_char;
    bool in_pic;
    char buf[256];
} LexerState;

static void flush_lexeme(LexerState *st) {
    if (st->buf[0] == '\0') return;
    defineTokenCategory(st->buf, st->start_line, st->start_col);
    if (strcasecmp(st->buf, "PIC") == 0 || strcasecmp(st->buf, "PICTURE") == 0)
        st->in_pic = true;
    st->buf[0] = '\0';
}

static bool handle_col7(LexerState *st, int *ch) {
    if (st->col_pos != 6 || *ch == '\n') return false;

    if (is_invalid_col7(*ch)) {
        char invalid[2] = { (char)*ch, '\0' };
        addToken("TOK_ERROR", invalid, st->line, 7);
        st->col_pos++;
        return true;
    }
    if (*ch == '*' || *ch == '/' || *ch == 'd' || *ch == 'D') {
        *ch = skip_to_eol(st->fp);
        return false;
    }
    if (*ch == '-') {
        *ch = fgetc(st->fp);
        st->col_pos++;
        if (st->quote_char != 0) {
            while (*ch == ' ' && st->col_pos < 72) {
                *ch = fgetc(st->fp);
                st->col_pos++;
            }
            if (*ch == st->quote_char) {
                st->col_pos++;
                return true;
            }
        }
    }
    return false;
}

static bool handle_pic(LexerState *st, int ch, int col) {
    if (!st->in_pic) return false;

    int next = fgetc(st->fp);
    if (next != EOF) ungetc(next, st->fp);

    bool next_blank = (next == ' ' || next == '\n' || next == '\r' || next == EOF);
    bool ends_pic = (ch == ' ' || ch == '\r' || ((ch == '.' || ch == ',') && next_blank));

    if (!ends_pic) {
        append_char(st->buf, sizeof(st->buf), ch, st->line, col, &st->start_line, &st->start_col);
        st->col_pos++;
        return true;
    }
    if (st->buf[0] != '\0' && strcasecmp(st->buf, "IS") != 0) {
        addToken("PIC_STRING", st->buf, st->start_line, st->start_col);
        st->buf[0] = '\0';
        st->in_pic = false;
    }
    return false;
}

static bool handle_quotes(LexerState *st, int ch, int col) {
    if (st->quote_char == 0 && (ch == '"' || ch == '\'')) {
        flush_lexeme(st);
        st->quote_char = (char)ch;
        append_char(st->buf, sizeof(st->buf), ch, st->line, col, &st->start_line, &st->start_col);
        st->col_pos++;
        return true;
    }
    if (st->quote_char != 0) {
        append_char(st->buf, sizeof(st->buf), ch, st->line, col, &st->start_line, &st->start_col);
        if (ch == st->quote_char) {
            st->quote_char = 0;
            flush_lexeme(st);
        }
        st->col_pos++;
        return true;
    }
    return false;
}

void readCharByChar(char *file) {
    decimal_comma = false;
    copy_depth = -1;
    lex_file(file);
}

static void lex_file(const char *file) {
    FILE *fp = fopen(file, "r");
    if (!fp) {
        perror("Error opening file");
        return;
    }

    copy_depth++;
    const char *slash = strrchr(file, '/');
    if (slash)
        snprintf(source_dirs[copy_depth], sizeof(source_dirs[0]), "%.*s/", (int)(slash - file), file);
    else
        source_dirs[copy_depth][0] = '\0';

    LexerState st = { .fp = fp, .line = 1, .col_pos = 6 };
    skip_sequence_area(st.fp, &st.line);

    int ch;
    while ((ch = fgetc(st.fp)) != EOF) {
        if (st.col_pos >= 72 && ch != '\n') ch = skip_to_eol(st.fp);
        if (ch == EOF) break;
        if (handle_col7(&st, &ch)) continue;
        if (ch == EOF) break;

        if (ch == '\n') {
            st.line++;
            st.col_pos = 6;
            skip_sequence_area(st.fp, &st.line);
            continue;
        }

        int col = st.col_pos + 1;
        if (handle_pic(&st, ch, col) || handle_quotes(&st, ch, col)) continue;

        /* decimal point inside a numeric literal: "1.5", or "1,5" after
           DECIMAL-POINT IS COMMA. Otherwise the comma is a separator: "MAX(1,2)" */
        if ((ch == '.' || (ch == ',' && decimal_comma)) && st.buf[0] != '\0' && is_number(st.buf) &&
            strchr(st.buf, '.') == NULL) {
            int next = fgetc(st.fp);
            if (next != EOF) ungetc(next, st.fp);
            if (isdigit((unsigned char)next)) {
                append_char(st.buf, sizeof(st.buf), '.', st.line, col, &st.start_line, &st.start_col);
                st.col_pos++;
                continue;
            }
        }

        if (!is_delimiter(ch)) {
            append_char(st.buf, sizeof(st.buf), ch, st.line, col, &st.start_line, &st.start_col);
        } else {
            if (st.buf[0] != '\0' && is_comment_entry(st.buf)) {
                st.buf[0] = '\0';
                if (skip_to_eol(st.fp) != EOF) ungetc('\n', st.fp);
                continue;
            }
            flush_lexeme(&st);
            emit_delimiter(st.fp, ch, st.line, &st.col_pos);
        }
        st.col_pos++;
    }

    flush_lexeme(&st);
    fclose(st.fp);
    copy_depth--;
}