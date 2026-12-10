#ifndef CODEGEN_H
#define CODEGEN_H

#include <stdbool.h>

/*
 * MIPS (MARS) code generator.
 *
 * Data items are laid out as in GnuCOBOL: every record is a byte image,
 * numeric DISPLAY items hold one digit per byte (negative values overpunch
 * the last digit), alphanumeric items are padded with spaces. Operands are
 * passed as text: "NAME", "NAME OF GROUP", "TAB(I, 2)", "X(1:3)",
 * literals ("'ABC'", "12.5", "-3"), figurative constants and
 * "FUNCTION NAME(args)".
 */

#define DD_MAX_VALUES 128
#define DD_MAX_INDEXES 8

typedef struct {
    int level;
    char *name;                       /* NULL when omitted */
    char *redefines;
    char *pic;
    int usage;                        /* 0 display, 1 binary/packed */
    int occurs;                       /* 0 = no OCCURS */
    char *index_names[DD_MAX_INDEXES];
    int index_count;
    char *values[DD_MAX_VALUES];      /* VALUE clause; 88 levels may have several */
    char *thru[DD_MAX_VALUES];        /* upper bound of "VALUE a THRU b" or NULL */
    int value_count;
    bool value_all;                   /* VALUE ALL literal */
    bool justified;
    bool blank_zero;
} DataDecl;

/* file organization */
#define CG_ORG_SEQUENTIAL 0
#define CG_ORG_LINE 1
#define CG_ORG_INDEXED 2

/* data sections */
#define CG_SEC_WORKING 0
#define CG_SEC_FILE 1
#define CG_SEC_LINKAGE 2
#define CG_SEC_LOCAL 3

void cg_init(void);
void cg_free(void);
int cg_write_file(const char *filename);

/* programs: the main program, then the COBOL subprograms it CALLs */
void cg_begin_program(const char *source_path, bool is_subprogram);
void cg_end_program(void);
void cg_abort_program(void);
const char *cg_next_subprogram(void);

/* data division */
void cg_set_decimal_comma(void);
void cg_section(int kind);
void cg_declare_file(const char *name, const char *assign, int org, const char *status_var);
void cg_fd_begin(const char *file_name);
void cg_fd_end(void);
void cg_data_item(const DataDecl *d);

/* procedure division */
void cg_procedure_using(const char *list);
void cg_procedure_start(void);
void cg_paragraph(const char *name, bool is_section);
void cg_exit(const char *what);     /* NULL, "PARAGRAPH", "SECTION", "PERFORM", "PROGRAM" */
void cg_stop_run(void);
void cg_goback(void);
void cg_goto(const char *target);
void cg_alter(const char *para, const char *target);

void cg_perform(const char *target, const char *thru);
void cg_perform_until_start(void);
void cg_perform_until_end(const char *target);
void cg_varying_start(const char *var, const char *from_val, const char *by_val);
void cg_varying_cond(void);
void cg_varying_inline_end(void);
void cg_varying_para_end(const char *target);
void cg_perform_inline_until_end(void);

void cg_if_start(void);
void cg_if_else(void);
void cg_if_end(void);

void cg_eval_start(const char *subject);
void cg_eval_when_eq(const char *val);
void cg_eval_when_lt(const char *val);
void cg_eval_when_gt(const char *val);
void cg_eval_when_numeric(bool negated);
void cg_eval_when_other(void);
void cg_eval_when_body(void);
void cg_eval_when_end(void);
void cg_eval_end(void);

/* conditions: each one leaves 0/1 on the condition stack */
void cg_cond_cmp(const char *lhs, const char *op, const char *rhs);
void cg_cond_is_numeric(const char *val, bool negated);
void cg_cond_name(const char *ref, bool negated);
void cg_cond_logic(const char *op);
void cg_cond_not(void);
void cg_cond_or_value(const char *val, bool negated);
void cg_cond_and_value(const char *val, bool negated);

/* arithmetic expressions (COMPUTE): postfix */
void cg_expr_push(const char *val);
void cg_expr_op(char op);
void cg_compute_store(const char *dst, bool rounded);

/* arithmetic statements; the operation is emitted by cg_arith_flush */
void cg_add(const char *val_list, const char *dst_list, const char *giving_list, bool rounded);
void cg_add_corr(const char *src, const char *dst, bool rounded);
void cg_subtract(const char *val_list, const char *dst_list, const char *giving_list, bool rounded);
void cg_subtract_corr(const char *src, const char *dst, bool rounded);
void cg_multiply(const char *val, const char *dst_list, const char *giving_list, bool rounded);
void cg_divide(const char *v1, const char *v2, const char *giving_list, const char *rem, bool into_mode, bool rounded);
void cg_arith_flush(void);

/* exception phrases (SIZE ERROR, AT END, INVALID KEY) of the last statement */
void cg_exc_begin(bool negated);
void cg_exc_end(void);

void cg_move(const char *src, const char *dst_list);
void cg_move_all(const char *src, const char *dst_list);
void cg_move_corr(const char *src, const char *dst);
void cg_initialize(const char *dst_list);
void cg_display_item(const char *val);
void cg_display_newline(void);
void cg_accept(const char *dst);
void cg_accept_from(const char *dst, const char *src, const char *fmt);
void cg_set(const char *dst_list, const char *val);
void cg_set_updown(const char *dst_list, const char *val, bool up);

void cg_screen_begin(const char *name);
void cg_screen_item(int line, const char *literal, const char *from_field, const char *to_field);

/* files */
void cg_open_end(void);
void cg_open(const char *mode, const char *file_name);
void cg_close(const char *file_list);
void cg_read(const char *file_name, const char *into_var);
void cg_write(const char *rec_name, const char *from_val);
void cg_start(const char *file_name);
void cg_sort_begin(const char *sd_file);
void cg_sort_key(const char *key, bool descending);
void cg_sort_end(const char *using_file, const char *giving_file);

/* SEARCH */
void cg_search_start(const char *table, bool all);
void cg_search_at_end_begin(void);
void cg_search_at_end_end(void);
void cg_search_when_begin(void);
void cg_search_when_cond(void);
void cg_search_when_end(void);
void cg_search_end(void);

/* INSPECT: mode 0 CHARACTERS, 1 ALL, 2 LEADING, 3 FIRST */
void cg_inspect_begin(const char *subject);
void cg_inspect_delim(bool before, const char *val);
void cg_inspect_tally(const char *counter, int mode, const char *pattern);
void cg_inspect_replace(int mode, const char *pattern, const char *by);
void cg_inspect_convert(const char *from, const char *to);
void cg_inspect_end(void);

/* UNSTRING */
void cg_unstring_begin(const char *src);
void cg_unstring_delim(const char *val, bool all);
void cg_unstring_into(const char *dst_list);

/* CALL */
void cg_call_arg(const char *val, bool by_value);
void cg_call(const char *name);

void cg_pop_discard(void);

#endif
