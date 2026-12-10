%define parse.trace

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "../lexer/lexer.h"
#include "../semantic/semantic.h"
#include "../codegen/codegen.h"

extern struct TokenList tokens;
extern size_t currentToken;

/* clauses of the SCREEN SECTION entry being parsed */
static int scr_line = 0;
static char *scr_value = NULL;
static char *scr_from = NULL;
static char *scr_to = NULL;

static void scr_set(char **slot, char *val) {
    free(*slot);
    *slot = val;
}

static void scr_entry_end(int level, char *name) {
    if (level == 1 && name) {
        sem_declare_screen(name);
        cg_screen_begin(name);
    }
    if (scr_value || scr_from || scr_to)
        cg_screen_item(scr_line, scr_value, scr_from, scr_to);
    scr_set(&scr_value, NULL);
    scr_set(&scr_from, NULL);
    scr_set(&scr_to, NULL);
    free(name);
}

/* clauses of the data description entry being parsed */
static DataDecl dd;

static void dd_reset(void) {
    free(dd.name);
    free(dd.redefines);
    free(dd.pic);
    for (int i = 0; i < dd.index_count; i++) free(dd.index_names[i]);
    for (int i = 0; i < dd.value_count; i++) { free(dd.values[i]); free(dd.thru[i]); }
    memset(&dd, 0, sizeof(dd));
}

static void dd_add_value(char *val, char *thru) {
    if (dd.value_count < DD_MAX_VALUES) {
        dd.values[dd.value_count] = val;
        dd.thru[dd.value_count] = thru;
        dd.value_count++;
    } else {
        free(val);
        free(thru);
    }
}

static void dd_finish(char *level_text, char *name) {
    dd.level = atoi(level_text);
    dd.name = name;
    if (name && strcasecmp(name, "FILLER") != 0) {
        int occ = dd.occurs > 0 ? dd.occurs : 1;
        if (dd.pic)
            sem_declare_var(dd.level, name, dd.pic, occ);
        else if (dd.level == 88 || dd.value_count > 0)
            sem_declare_var(dd.level, name, "X", 1);
        else
            sem_declare_group(dd.level, name, occ);
    }
    for (int i = 0; i < dd.index_count; i++)
        sem_declare_var(77, dd.index_names[i], "9(4)", 1);
    cg_data_item(&dd);
    dd_reset();
    free(level_text);
}

/* SELECT clauses */
static int sel_org = CG_ORG_SEQUENTIAL;
static char *sel_status = NULL;

/* INSPECT TALLYING counter, SORT key direction */
static char *insp_counter = NULL;
static bool sort_desc = false;

static char *str_binop(char *lhs, const char *op, char *rhs) {
    char *res = malloc(strlen(lhs) + strlen(op) + strlen(rhs) + 3);
    if (!res) exit(EXIT_FAILURE);
    sprintf(res, "%s %s %s", lhs, op, rhs);
    free(lhs); free(rhs);
    return res;
}

static char *str_wrap(char *inner) {
    char *res = malloc(strlen(inner) + 3);
    if (!res) exit(EXIT_FAILURE);
    sprintf(res, "(%s)", inner);
    free(inner);
    return res;
}

int yylex(void);
void yyerror(const char *s);
%}

%union {
    int ival;
    float fval;
    char *sval;
}

%left OR
%left AND
%left PLUS MINUS
%left MULTIPLY_OP DIVIDE_OP
%right POWER

%token IDENTIFICATION ENVIRONMENT DATA PROCEDURE DIVISION SECTION
%token PROGRAM_ID CONFIGURATION INPUT_OUTPUT FILE_TOKEN
%token WORKING_STORAGE LOCAL_STORAGE LINKAGE SCREEN
%token SOURCE_COMPUTER OBJECT_COMPUTER SPECIAL_NAMES DECIMAL_POINT
%token FILE_CONTROL IO_CONTROL SELECT ASSIGN LINE SEQUENTIAL
%token OF FD OR AND PIC PICTURE COMP VALUE VALUES
%token REDEFINES THRU USAGE
%token ROUNDED COLUMN

%token DISPLAY ACCEPT MOVE TO PERFORM VARYING FROM FOR BY UNTIL TIMES END_PERFORM
%token IF THEN ELSE END_IF
%token ADD SUBTRACT MULTIPLY DIVIDE COMPUTE GIVING INTO

%token STOP RUN GOBACK EXIT_TOKEN CONTINUE GO INITIALIZE
%token ALPHANUMERIC_KW NUMERIC_KW CALL USING COPY LENGTH END END_READ

%token PROGRAM ZERO ZEROS ZEROES SPACE SPACES

%token DOT COLON PLUS MINUS EQUAL LESS GREATER THAN
%token MULTIPLY_OP DIVIDE_OP POWER GREATERTHAN EQUALORLESS EQUALORGREATER
%token LPARENTHESIS RPARENTHESIS COMMA

%token <sval> IDENTIFIER NUMERIC ALPHANUMERIC PIC_STRING PARAGRAPH_NAME

%token REMAINDER ON SIZE ERROR FUNCTION OCCURS INDEXED
%token SET SEARCH AT WHEN END_SEARCH
%token INSPECT TALLYING CHARACTERS ALL BEFORE AFTER INITIAL LEADING REPLACING FIRST CONVERTING

%token OPEN INPUT OUTPUT EXTEND IO CLOSE WRITE READ REWRITE
%token ORGANIZATION ACCESS MODE DYNAMIC RECORD KEY ALTERNATE STATUS IS BLOCK CONTAINS RECORDS
%token START INVALID NOT WITH NO ADVANCING EVALUATE OTHER END_EVALUATE

%token TRUE_KW FALSE_KW ASCENDING DESCENDING DUPLICATES
%token ALTER PROCEED UNSTRING DELIMITED END_UNSTRING CRT CURSOR
%token END_WRITE END_START
%token CORRESPONDING
%token SD SORT
%token BLANK
/* "NOT" in front of AT END / ON SIZE ERROR / INVALID KEY (see yylex) */
%token NOT_EXC_AT NOT_EXC_SIZE NOT_EXC_INVALID

%type <sval> func_expr
%type <sval> func_args func_name
%type <ival> optional_rounded
%type <sval> literal_val para_ref data_name_opt accept_from_fmt
%type <sval> value data_level picture assign_target
%type <sval> identifier_list identifier_reference value_list cond_val
%type <sval> display_argument display_arguments subscript
%type <sval> read_modifiers read_head perform_until_head perform_para_varying_head

%precedence IF_WITHOUT_ELSE
%precedence ELSE

%start prog

%destructor { free($$); } <sval>

%%

prog:
    divisions end_program
;

end_program:
    END PROGRAM IDENTIFIER DOT { free($3); }
  | %empty
;

divisions:
    identification_division
  | identification_division environment_division
  | identification_division data_division
  | identification_division procedure_division
  | identification_division environment_division data_division
  | identification_division environment_division procedure_division
  | identification_division data_division procedure_division
  | identification_division environment_division data_division procedure_division
;

identification_division:
    IDENTIFICATION DIVISION DOT
    PROGRAM_ID DOT IDENTIFIER DOT { free($6); }
  | IDENTIFICATION DIVISION DOT
    PROGRAM_ID DOT ALPHANUMERIC DOT { free($6); }
;

environment_division:
    ENVIRONMENT DIVISION DOT
    environment_sections
;

environment_sections:
    %empty
  | environment_sections configuration_section
  | environment_sections input_output_section
;

configuration_section:
    CONFIGURATION SECTION DOT
    configuration_paragraphs
;

configuration_paragraphs:
    %empty
  | configuration_paragraphs special_names_paragraph
  | configuration_paragraphs SOURCE_COMPUTER DOT IDENTIFIER DOT { free($4); }
  | configuration_paragraphs OBJECT_COMPUTER DOT IDENTIFIER DOT { free($4); }
;

special_names_paragraph:
    SPECIAL_NAMES DOT special_names_clauses DOT
  | SPECIAL_NAMES DOT
;

special_names_clauses:
    special_names_clause
  | special_names_clauses special_names_clause
;

special_names_clause:
    DECIMAL_POINT IS COMMA { cg_set_decimal_comma(); }
  | DECIMAL_POINT COMMA { cg_set_decimal_comma(); }
  | CRT STATUS IS IDENTIFIER { free($4); }
  | CRT STATUS IDENTIFIER { free($3); }
  | CURSOR IS IDENTIFIER { free($3); }
  | CURSOR IDENTIFIER { free($2); }
;

para_ref:
    PARAGRAPH_NAME { $$ = $1; }
  | IDENTIFIER { $$ = $1; }
;

alter_statement:
    ALTER para_ref TO PROCEED TO para_ref
    {
        sem_register_paragraph_call($2);
        sem_register_paragraph_call($6);
        cg_alter($2, $6);
        free($2); free($6);
    }
  | ALTER para_ref TO para_ref
    {
        sem_register_paragraph_call($2);
        sem_register_paragraph_call($4);
        cg_alter($2, $4);
        free($2); free($4);
    }
;

unstring_delim:
    value { sem_check_var_exists($1); cg_unstring_delim($1, false); free($1); }
  | ALL value { sem_check_var_exists($2); cg_unstring_delim($2, true); free($2); }
;

unstring_delims:
    unstring_delim
  | unstring_delims OR unstring_delim
;

unstring_end:
    %empty
  | END_UNSTRING
;

unstring_statement:
    UNSTRING value { sem_check_var_exists($2); cg_unstring_begin($2); free($2); }
    DELIMITED BY unstring_delims INTO identifier_list
    {
        sem_check_var_exists($8);
        cg_unstring_into($8);
        free($8);
    }
    unstring_end
;

input_output_section:
    INPUT_OUTPUT SECTION DOT
    input_output_paragraphs
;

input_output_paragraphs:
    %empty
  | input_output_paragraphs file_control_section
;

file_control_section:
    FILE_CONTROL DOT select_clauses
;

select_clauses:
    select_clause
  | select_clauses select_clause
;

select_clause:
    SELECT IDENTIFIER ASSIGN TO assign_target select_options DOT
    {
        sem_declare_file($2);
        cg_declare_file($2, $5, sel_org, sel_status);
        free($2);
        free($5);
        free(sel_status);
        sel_status = NULL;
        sel_org = CG_ORG_SEQUENTIAL;
    }
;

assign_target:
    IDENTIFIER { $$ = $1; }
  | ALPHANUMERIC { $$ = $1; }
;

select_options:
    %empty
  | select_options ORGANIZATION INDEXED { sel_org = CG_ORG_INDEXED; }
  | select_options ORGANIZATION IS INDEXED { sel_org = CG_ORG_INDEXED; }
  | select_options ORGANIZATION SEQUENTIAL { sel_org = CG_ORG_SEQUENTIAL; }
  | select_options ORGANIZATION IS SEQUENTIAL { sel_org = CG_ORG_SEQUENTIAL; }
  | select_options ORGANIZATION LINE SEQUENTIAL { sel_org = CG_ORG_LINE; }
  | select_options ORGANIZATION IS LINE SEQUENTIAL { sel_org = CG_ORG_LINE; }
  | select_options ACCESS MODE DYNAMIC
  | select_options ACCESS MODE IS DYNAMIC
  | select_options ACCESS MODE SEQUENTIAL
  | select_options ACCESS MODE IS SEQUENTIAL
  | select_options RECORD KEY IDENTIFIER { free($4); }
  | select_options RECORD KEY IS IDENTIFIER { free($5); }
  | select_options ALTERNATE RECORD KEY IDENTIFIER { free($5); }
  | select_options ALTERNATE RECORD KEY IS IDENTIFIER { free($6); }
  | select_options FILE_TOKEN STATUS IDENTIFIER { free(sel_status); sel_status = $4; }
  | select_options FILE_TOKEN STATUS IS IDENTIFIER { free(sel_status); sel_status = $5; }
  | select_options ALTERNATE RECORD KEY IDENTIFIER WITH DUPLICATES { free($5); }
  | select_options ALTERNATE RECORD KEY IS IDENTIFIER WITH DUPLICATES { free($6); }
;

fd_clauses:
    %empty
  | fd_clauses BLOCK CONTAINS NUMERIC RECORDS { free($4); }
  | fd_clauses RECORD CONTAINS NUMERIC CHARACTERS { free($4); }
  | fd_clauses DATA RECORD IS IDENTIFIER { free($5); }
  | fd_clauses DATA RECORD IDENTIFIER { free($4); }
;

open_statement:
    OPEN open_items { cg_open_end(); }
;

open_items:
    open_item
  | open_items open_item
;

literal_val:
    NUMERIC { $$ = $1; }
  | ALPHANUMERIC { $$ = $1; }
  | ZERO { $$ = strdup("ZERO"); }
  | ZEROS { $$ = strdup("ZEROS"); }
  | ZEROES { $$ = strdup("ZEROES"); }
  | SPACE { $$ = strdup("SPACE"); }
  | SPACES { $$ = strdup("SPACES"); }
  | TRUE_KW { $$ = strdup("TRUE"); }
  | FALSE_KW { $$ = strdup("FALSE"); }
;

open_item:
    OUTPUT open_output_files
  | INPUT open_input_files
  | EXTEND open_extend_files
  | IO open_io_files
;

open_output_files:
    IDENTIFIER { sem_check_file_exists($1); cg_open("OUTPUT", $1); free($1); }
  | open_output_files IDENTIFIER { sem_check_file_exists($2); cg_open("OUTPUT", $2); free($2); }
;

open_input_files:
    IDENTIFIER { sem_check_file_exists($1); cg_open("INPUT", $1); free($1); }
  | open_input_files IDENTIFIER { sem_check_file_exists($2); cg_open("INPUT", $2); free($2); }
;

open_extend_files:
    IDENTIFIER { sem_check_file_exists($1); cg_open("EXTEND", $1); free($1); }
  | open_extend_files IDENTIFIER { sem_check_file_exists($2); cg_open("EXTEND", $2); free($2); }
;

open_io_files:
    IDENTIFIER { sem_check_file_exists($1); cg_open("IO", $1); free($1); }
  | open_io_files IDENTIFIER { sem_check_file_exists($2); cg_open("IO", $2); free($2); }
;

data_division:
    DATA DIVISION DOT
    data_sections
;

data_sections:
    %empty
  | data_sections file_section
  | data_sections working_storage_section
  | data_sections local_storage_section
  | data_sections linkage_section
  | data_sections screen_section
;

screen_section:
    SCREEN SECTION DOT screen_entries
;

screen_entries:
    %empty
  | screen_entries screen_entry
;

screen_entry:
    data_level screen_clauses DOT { scr_entry_end(atoi($1), NULL); free($1); }
  | data_level IDENTIFIER screen_clauses DOT { scr_entry_end(atoi($1), $2); free($1); }
;

screen_clauses:
    %empty
  | screen_clauses screen_clause
;

screen_clause:
    BLANK SCREEN
  | BLANK LINE
  | LINE NUMERIC { scr_line = atoi($2); free($2); }
  | COLUMN NUMERIC { free($2); }
  | picture { free($1); }
  | VALUE literal_val { scr_set(&scr_value, $2); }
  | VALUE IS literal_val { scr_set(&scr_value, $3); }
  | FROM identifier_reference { sem_check_var_exists($2); scr_set(&scr_from, $2); }
  | TO identifier_reference { sem_check_var_exists($2); scr_set(&scr_to, $2); }
  | USING identifier_reference
    {
        sem_check_var_exists($2);
        scr_set(&scr_from, strdup($2));
        scr_set(&scr_to, $2);
    }
;

file_section:
    FILE_TOKEN SECTION DOT { cg_section(CG_SEC_FILE); } file_descriptions
;

file_descriptions:
    %empty
  | file_descriptions file_description
;

file_description:
    FD IDENTIFIER { sem_check_file_exists($2); cg_fd_begin($2); free($2); }
    fd_clauses DOT data_declarations { cg_fd_end(); }
  | SD IDENTIFIER { sem_check_file_exists($2); cg_fd_begin($2); free($2); }
    fd_clauses DOT data_declarations { cg_fd_end(); }
;

sort_dir:
    ASCENDING { sort_desc = false; }
  | DESCENDING { sort_desc = true; }
;

opt_on:
    %empty
  | ON
;

opt_is:
    %empty
  | IS
;

sort_key_clause:
    opt_on sort_dir KEY opt_is sort_key_list
;

sort_key_clauses:
    sort_key_clause
  | sort_key_clauses sort_key_clause
;

sort_key_list:
    identifier_reference { sem_check_var_exists($1); cg_sort_key($1, sort_desc); free($1); }
  | sort_key_list identifier_reference { sem_check_var_exists($2); cg_sort_key($2, sort_desc); free($2); }
;

sort_statement:
    SORT IDENTIFIER { sem_check_file_exists($2); cg_sort_begin($2); free($2); }
    sort_key_clauses USING IDENTIFIER GIVING IDENTIFIER
    {
        sem_check_file_exists($6);
        sem_check_file_exists($8);
        cg_sort_end($6, $8);
        free($6); free($8);
    }
;

working_storage_section:
    WORKING_STORAGE SECTION DOT { cg_section(CG_SEC_WORKING); } data_declarations
;

local_storage_section:
    LOCAL_STORAGE SECTION DOT { cg_section(CG_SEC_LOCAL); } data_declarations
;

linkage_section:
    LINKAGE SECTION DOT { cg_section(CG_SEC_LINKAGE); } data_declarations
;

data_declarations:
    %empty
  | data_declarations data_declaration
  | data_declarations copy_statement
;

copy_statement:
    COPY IDENTIFIER DOT { sem_register_copybook($2); free($2); }
;

data_declaration:
    data_level data_name_opt data_clauses DOT { dd_finish($1, $2); }
;

data_name_opt:
    %empty { $$ = NULL; }
  | IDENTIFIER { $$ = $1; }
;

data_clauses:
    %empty
  | data_clauses data_clause
;

data_clause:
    REDEFINES IDENTIFIER { free(dd.redefines); dd.redefines = $2; }
  | picture { free(dd.pic); dd.pic = $1; }
  | COMP { dd.usage = 1; }
  | USAGE COMP { dd.usage = 1; }
  | USAGE IS COMP { dd.usage = 1; }
  | USAGE DISPLAY
  | USAGE IS DISPLAY
  | VALUE value_entries
  | VALUE IS value_entries
  | VALUES value_entries
  | VALUE ALL value { dd.value_all = true; dd_add_value($3, NULL); }
  | VALUE IS ALL value { dd.value_all = true; dd_add_value($4, NULL); }
  | OCCURS NUMERIC TIMES { dd.occurs = atoi($2); free($2); }
  | OCCURS NUMERIC { dd.occurs = atoi($2); free($2); }
  | ASCENDING KEY opt_is IDENTIFIER { free($4); }
  | DESCENDING KEY opt_is IDENTIFIER { free($4); }
  | INDEXED BY index_names
  | BLANK WHEN ZERO { dd.blank_zero = true; }
;

index_names:
    IDENTIFIER
    {
        if (dd.index_count < DD_MAX_INDEXES) dd.index_names[dd.index_count++] = $1;
        else free($1);
    }
  | index_names IDENTIFIER
    {
        if (dd.index_count < DD_MAX_INDEXES) dd.index_names[dd.index_count++] = $2;
        else free($2);
    }
;

value_entries:
    value_entry
  | value_entries value_entry
  | value_entries COMMA value_entry
;

value_entry:
    value { dd_add_value($1, NULL); }
  | value THRU value { dd_add_value($1, $3); }
;

data_level:
    NUMERIC { $$ = $1; }
;

picture:
    PIC PIC_STRING { $$ = $2; }
  | PICTURE PIC_STRING { $$ = $2; }
;

expression:
    value
    {
        sem_check_numeric($1);
        cg_expr_push($1);
        free($1);
    }
  | LPARENTHESIS expression RPARENTHESIS
  | expression PLUS expression { cg_expr_op('+'); }
  | expression MINUS expression { cg_expr_op('-'); }
  | expression MULTIPLY_OP expression { cg_expr_op('*'); }
  | expression DIVIDE_OP expression { cg_expr_op('/'); }
  | expression POWER expression { cg_expr_op('^'); }
;

procedure_division:
    PROCEDURE DIVISION procedure_using DOT { cg_procedure_start(); }
    procedure_body
;

procedure_using:
    %empty
  | USING identifier_list { cg_procedure_using($2); free($2); }
;

procedure_body:
    %empty
  | procedure_body paragraph
  | procedure_body statement
  | procedure_body DOT
;

paragraph:
    PARAGRAPH_NAME DOT { sem_declare_paragraph($1); cg_paragraph($1, false); free($1); }
  | PARAGRAPH_NAME SECTION DOT { sem_declare_paragraph($1); cg_paragraph($1, true); free($1); }
;

statement:
    display_statement
  | move_statement
  | accept_statement
  | arithmetic_statement
  | compute_statement
  | stop_statement
  | perform_statement
  | if_statement
  | set_statement
  | search_statement
  | inspect_statement
  | open_statement
  | close_statement
  | write_statement
  | read_statement
  | start_statement
  | evaluate_statement
  | exit_statement
  | continue_statement
  | goto_statement
  | initialize_statement
  | call_statement
  | alter_statement
  | unstring_statement
  | sort_statement
;

exit_statement:
    EXIT_TOKEN { cg_exit(NULL); }
  | EXIT_TOKEN PROGRAM { cg_exit("PROGRAM"); }
  | EXIT_TOKEN SECTION { cg_exit("SECTION"); }
  | EXIT_TOKEN PERFORM { cg_exit("PERFORM"); }
  | EXIT_TOKEN IDENTIFIER { cg_exit($2); free($2); }
;

continue_statement:
    CONTINUE
;

goto_statement:
    GO TO PARAGRAPH_NAME
    {
        sem_register_paragraph_call($3);
        cg_goto($3);
        free($3);
    }
;

initialize_statement:
    INITIALIZE identifier_list initialize_replacing
    {
        sem_check_var_exists($2);
        cg_initialize($2);
        free($2);
    }
;

initialize_replacing:
    %empty
  | REPLACING initialize_replacing_items
;

initialize_replacing_items:
    initialize_replacing_item
  | initialize_replacing_items initialize_replacing_item
;

initialize_replacing_item:
    ALPHANUMERIC_KW BY value { free($3); }
  | NUMERIC_KW BY value { free($3); }
;

call_statement:
    CALL value call_using { cg_call($2); free($2); }
;

call_using:
    %empty
  | USING call_args
;

call_args:
    call_arg
  | call_args call_arg
  | call_args COMMA call_arg
;

call_arg:
    value { cg_call_arg($1, false); free($1); }
  | BY IDENTIFIER value { cg_call_arg($3, false); free($2); free($3); }
  | BY VALUE value { cg_call_arg($3, true); free($3); }
;

read_head:
    READ IDENTIFIER read_modifiers
    {
        sem_check_file_exists($2);
        cg_read($2, $3);
        free($3);
        $$ = $2;
    }
;

read_statement:
    read_head read_at_end_clauses END_READ { free($1); }
  | read_head read_at_end_clauses { free($1); }
  | read_head END_READ { free($1); }
  | read_head { free($1); }
  | read_head invalid_key_clauses { free($1); }
  | read_head invalid_key_clauses END_READ { free($1); }
;

read_at_end_clauses:
    at_end_clause
  | not_at_end_clause
  | at_end_clause not_at_end_clause
;

at_end_head:
    AT END { cg_exc_begin(false); }
  | END { cg_exc_begin(false); }
;

not_at_end_head:
    NOT_EXC_AT AT END { cg_exc_begin(true); }
  | NOT_EXC_AT END { cg_exc_begin(true); }
;

at_end_clause:
    at_end_head statement_list { cg_exc_end(); }
;

not_at_end_clause:
    not_at_end_head statement_list { cg_exc_end(); }
;

read_modifiers:
    %empty { $$ = NULL; }
  | read_modifiers INTO IDENTIFIER { sem_check_var_exists($3); free($1); $$ = $3; }
  | read_modifiers RECORD { $$ = $1; }
  | read_modifiers KEY IDENTIFIER { sem_check_var_exists($3); free($3); $$ = $1; }
  | read_modifiers KEY IS IDENTIFIER { sem_check_var_exists($4); free($4); $$ = $1; }
;

write_head:
    WRITE IDENTIFIER { sem_check_var_exists($2); cg_write($2, NULL); free($2); }
  | WRITE IDENTIFIER FROM value
    {
        sem_check_var_exists($2); sem_check_var_exists($4);
        cg_write($2, $4);
        free($2); free($4);
    }
;

write_statement:
    write_head
  | write_head END_WRITE
  | write_head invalid_key_clauses
  | write_head invalid_key_clauses END_WRITE
;

invalid_head:
    INVALID KEY { cg_exc_begin(false); }
  | INVALID { cg_exc_begin(false); }
;

not_invalid_head:
    NOT_EXC_INVALID INVALID KEY { cg_exc_begin(true); }
  | NOT_EXC_INVALID INVALID { cg_exc_begin(true); }
;

invalid_clause:
    invalid_head statement_list { cg_exc_end(); }
;

not_invalid_clause:
    not_invalid_head statement_list { cg_exc_end(); }
;

invalid_key_clauses:
    invalid_clause
  | not_invalid_clause
  | invalid_clause not_invalid_clause
;

start_head:
    START IDENTIFIER start_key { sem_check_file_exists($2); cg_start($2); free($2); }
;

start_statement:
    start_head
  | start_head invalid_key_clauses
  | start_head invalid_key_clauses END_START
;

start_key:
    KEY start_is start_relation start_to value { sem_check_var_exists($5); free($5); }
;

start_is:
    %empty
  | IS
;

start_to:
    %empty
  | TO
;

start_relation:
    EQUAL
  | GREATERTHAN
  | EQUALORGREATER
;

evaluate_head:
    EVALUATE value { sem_check_var_exists($2); cg_eval_start($2); free($2); }
;

evaluate_statement:
    evaluate_head when_clauses END_EVALUATE { cg_eval_end(); }
;

when_clauses:
    when_clause
  | when_clauses when_clause
;

when_heads:
    when_head
  | when_heads when_head
;

when_head:
    WHEN value { cg_eval_when_eq($2); free($2); }
  | WHEN LESS value { cg_eval_when_lt($3); free($3); }
  | WHEN GREATER value { cg_eval_when_gt($3); free($3); }
  | WHEN IS NOT NUMERIC_KW { cg_eval_when_numeric(true); }
  | WHEN IS NUMERIC_KW { cg_eval_when_numeric(false); }
  | WHEN NOT NUMERIC_KW { cg_eval_when_numeric(true); }
  | WHEN NUMERIC_KW { cg_eval_when_numeric(false); }
  | WHEN OTHER { cg_eval_when_other(); }
;

when_clause:
    when_heads { cg_eval_when_body(); } statement_list { cg_eval_when_end(); }
;

close_statement:
    CLOSE identifier_list { sem_check_file_exists($2); cg_close($2); free($2); }
;

inspect_statement:
    INSPECT value { sem_check_var_exists($2); cg_inspect_begin($2); free($2); }
    inspect_body { cg_inspect_end(); }
;

inspect_body:
    TALLYING tally_list
  | REPLACING replacing_clauses
  | TALLYING tally_list REPLACING replacing_clauses
  | CONVERTING value TO value insp_delims
    {
        cg_inspect_convert($2, $4);
        free($2); free($4);
    }
;

tally_list:
    identifier_reference FOR
    {
        sem_check_numeric($1);
        free(insp_counter);
        insp_counter = $1;
    }
    tally_items
;

tally_items:
    tally_item
  | tally_items tally_item
;

tally_item:
    CHARACTERS insp_delims { cg_inspect_tally(insp_counter, 0, NULL); }
  | ALL value insp_delims { cg_inspect_tally(insp_counter, 1, $2); free($2); }
  | LEADING value insp_delims { cg_inspect_tally(insp_counter, 2, $2); free($2); }
;

replacing_clauses:
    replacing_clause
  | replacing_clauses replacing_clause
;

replacing_clause:
    FIRST value BY value insp_delims { cg_inspect_replace(3, $2, $4); free($2); free($4); }
  | ALL value BY value insp_delims { cg_inspect_replace(1, $2, $4); free($2); free($4); }
  | LEADING value BY value insp_delims { cg_inspect_replace(2, $2, $4); free($2); free($4); }
  | CHARACTERS BY value insp_delims { cg_inspect_replace(0, NULL, $3); free($3); }
;

opt_initial:
    %empty
  | INITIAL
;

insp_delims:
    %empty
  | insp_delims BEFORE opt_initial value { cg_inspect_delim(true, $4); free($4); }
  | insp_delims AFTER opt_initial value { cg_inspect_delim(false, $4); free($4); }
;

optional_rounded:
    %empty { $$ = 0; }
  | ROUNDED { $$ = 1; }
;

compute_body:
    COMPUTE identifier_reference optional_rounded EQUAL expression
    {
        sem_check_numeric($2);
        cg_compute_store($2, $3);
        free($2);
    }
;

compute_statement:
    compute_body { cg_arith_flush(); }
  | compute_body size_error_clauses
;

set_statement:
    SET identifier_reference TO value
    {
        sem_check_var_exists($2);
        sem_check_var_exists($4);
        cg_set($2, $4);
        free($2); free($4);
    }
  | SET identifier_reference IDENTIFIER BY value
    {
        sem_check_var_exists($2);
        sem_check_var_exists($5);
        cg_set_updown($2, $5, strcasecmp($3, "UP") == 0);
        free($2); free($3); free($5);
    }
;

optional_then:
    %empty
  | THEN
;

if_head:
    IF condition optional_then { cg_if_start(); }
;

else_head:
    ELSE { cg_if_else(); }
;

if_statement:
    if_head statement_list %prec IF_WITHOUT_ELSE { cg_if_end(); }
  | if_head statement_list else_head statement_list { cg_if_end(); }
  | if_head statement_list END_IF { cg_if_end(); }
  | if_head statement_list else_head statement_list END_IF { cg_if_end(); }
;

statement_list:
    %empty
  | statement_list statement
;

display_at_clause:
    AT LINE value COLUMN value { free($3); free($5); }
  | AT LINE value { free($3); }
  | AT COLUMN value { free($3); }
  | AT value { free($2); }
;

display_statement:
    DISPLAY display_arguments { cg_display_newline(); free($2); }
  | DISPLAY display_arguments WITH NO ADVANCING { free($2); }
  | DISPLAY display_arguments display_at_clause { cg_display_newline(); free($2); }
  | DISPLAY display_arguments display_at_clause WITH NO ADVANCING { free($2); }
;

perform_until_head:
    PERFORM PARAGRAPH_NAME UNTIL
    {
        sem_register_paragraph_call($2);
        cg_perform_until_start();
        $$ = $2;
    }
;

perform_para_varying_head:
    PERFORM PARAGRAPH_NAME VARYING identifier_reference FROM value BY value UNTIL
    {
        sem_register_paragraph_call($2);
        sem_check_numeric($4);
        cg_varying_start($4, $6, $8);
        $$ = $2;
        free($4); free($6); free($8);
    }
;

perform_inline_varying_head:
    PERFORM VARYING identifier_reference FROM value BY value UNTIL
    {
        sem_check_numeric($3);
        cg_varying_start($3, $5, $7);
        free($3); free($5); free($7);
    }
;

perform_inline_varying_cond:
    perform_inline_varying_head condition { cg_varying_cond(); }
;

perform_inline_until_head:
    PERFORM UNTIL { cg_perform_until_start(); }
;

perform_inline_until_cond:
    perform_inline_until_head condition { cg_varying_cond(); }
;

perform_statement:
    PERFORM PARAGRAPH_NAME
    {
        sem_register_paragraph_call($2);
        cg_perform($2, NULL);
        free($2);
    }
  | PERFORM PARAGRAPH_NAME THRU para_ref
    {
        sem_register_paragraph_call($2);
        sem_register_paragraph_call($4);
        cg_perform($2, $4);
        free($2); free($4);
    }
  | perform_until_head condition
    {
        cg_perform_until_end($1);
        free($1);
    }
  | perform_para_varying_head condition
    {
        cg_varying_para_end($1);
        free($1);
    }
  | perform_inline_varying_cond statement_list END_PERFORM
    {
        cg_varying_inline_end();
    }
  | perform_inline_until_cond statement_list END_PERFORM
    {
        cg_perform_inline_until_end();
    }
;

/* function arguments keep the whole expression as text, e.g. "A * (B - 2)";
   codegen parses it */
func_expr:
    value { sem_check_var_exists($1); $$ = $1; }
  | LPARENTHESIS func_expr RPARENTHESIS { $$ = str_wrap($2); }
  | func_expr PLUS func_expr { $$ = str_binop($1, "+", $3); }
  | func_expr MINUS func_expr { $$ = str_binop($1, "-", $3); }
  | func_expr MULTIPLY_OP func_expr { $$ = str_binop($1, "*", $3); }
  | func_expr DIVIDE_OP func_expr { $$ = str_binop($1, "/", $3); }
  | func_expr POWER func_expr { $$ = str_binop($1, "**", $3); }
;

func_name:
    IDENTIFIER { $$ = $1; }
  | LENGTH { $$ = strdup("LENGTH"); }
;

func_args:
    func_expr { $$ = $1; }
  | func_args COMMA func_expr
    {
        $$ = malloc(strlen($1) + strlen($3) + 3);
        sprintf($$, "%s, %s", $1, $3);
        free($1); free($3);
    }
;

value:
    NUMERIC { $$ = $1; }
  | MINUS NUMERIC
    {
        $$ = malloc(strlen($2) + 2);
        sprintf($$, "-%s", $2);
        free($2);
    }
  | PLUS NUMERIC { $$ = $2; }
  | ALPHANUMERIC { $$ = $1; }
  | identifier_reference { $$ = $1; }
  | ZERO { $$ = strdup("ZERO"); }
  | ZEROS { $$ = strdup("ZEROS"); }
  | ZEROES { $$ = strdup("ZEROES"); }
  | SPACE { $$ = strdup("SPACE"); }
  | SPACES { $$ = strdup("SPACES"); }
  | TRUE_KW { $$ = strdup("TRUE"); }
  | FALSE_KW { $$ = strdup("FALSE"); }
  | LENGTH OF identifier_reference
    {
        sem_check_var_exists($3);
        $$ = malloc(strlen($3) + 18);
        sprintf($$, "FUNCTION LENGTH(%s)", $3);
        free($3);
    }
  | FUNCTION func_name LPARENTHESIS func_args RPARENTHESIS
    {
        $$ = malloc(strlen($2) + strlen($4) + 12);
        sprintf($$, "FUNCTION %s(%s)", $2, $4);
        free($2); free($4);
    }
  | FUNCTION func_name
  {
      $$ = malloc(strlen($2) + 12);
      sprintf($$, "FUNCTION %s()", $2);
      free($2);
  }
;

cond_val:
    value { $$ = $1; }
  | cond_val PLUS value
    {
        sem_check_numeric($1); sem_check_numeric($3);
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s + %s", $1, $3);
        free($1); free($3);
    }
  | cond_val MINUS value
    {
        sem_check_numeric($1); sem_check_numeric($3);
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s - %s", $1, $3);
        free($1); free($3);
    }
;

condition:
    LPARENTHESIS condition RPARENTHESIS
  | NOT LPARENTHESIS condition RPARENTHESIS { cg_cond_not(); }
  | condition AND condition { cg_cond_logic("AND"); }
  | condition OR condition { cg_cond_logic("OR"); }
  | condition OR literal_val { cg_cond_or_value($3, false); free($3); }
  | identifier_reference { sem_check_var_exists($1); cg_cond_name($1, false); free($1); }
  | NOT identifier_reference { sem_check_var_exists($2); cg_cond_name($2, true); free($2); }
  | cond_val EQUAL cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, "==", $3); free($1); free($3); }
  | cond_val EQUAL TO cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "==", $4); free($1); free($4); }
  | cond_val NOT EQUAL cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "!=", $4); free($1); free($4); }
  | cond_val NOT EQUAL TO cond_val { sem_check_var_exists($1); sem_check_var_exists($5); cg_cond_cmp($1, "!=", $5); free($1); free($5); }
  | cond_val GREATERTHAN cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, ">", $3); free($1); free($3); }
  | cond_val GREATER THAN cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, ">", $4); free($1); free($4); }
  | cond_val GREATER cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, ">", $3); free($1); free($3); }
  | cond_val NOT GREATER cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "<=", $4); free($1); free($4); }
  | cond_val NOT GREATER THAN cond_val { sem_check_var_exists($1); sem_check_var_exists($5); cg_cond_cmp($1, "<=", $5); free($1); free($5); }
  | cond_val NOT GREATERTHAN cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "<=", $4); free($1); free($4); }
  | cond_val LESS cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, "<", $3); free($1); free($3); }
  | cond_val LESS THAN cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "<", $4); free($1); free($4); }
  | cond_val NOT LESS cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, ">=", $4); free($1); free($4); }
  | cond_val NOT LESS THAN cond_val { sem_check_var_exists($1); sem_check_var_exists($5); cg_cond_cmp($1, ">=", $5); free($1); free($5); }
  | cond_val EQUALORLESS cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, "<=", $3); free($1); free($3); }
  | cond_val EQUALORGREATER cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, ">=", $3); free($1); free($3); }
  | cond_val IS NUMERIC_KW { sem_check_var_exists($1); cg_cond_is_numeric($1, false); free($1); }
  | cond_val IS NOT NUMERIC_KW { sem_check_var_exists($1); cg_cond_is_numeric($1, true); free($1); }
  | condition AND literal_val { cg_cond_and_value($3, false); free($3); }
  | condition AND NOT literal_val { cg_cond_and_value($4, true); free($4); }
  | condition OR NOT literal_val { cg_cond_or_value($4, true); free($4); }
;


display_arguments:
    display_argument { $$ = $1; }
  | display_arguments display_argument { $$ = $1; free($2); }
  | display_arguments COMMA display_argument { $$ = $1; free($3); }
  | display_arguments display_at_clause display_argument { $$ = $1; free($3); }
;

display_argument:
    value
    {
        sem_check_var_exists($1);
        cg_display_item($1);
        $$ = $1;
    }
;

size_error_head:
    ON SIZE ERROR { cg_exc_begin(false); }
  | SIZE ERROR { cg_exc_begin(false); }
;

not_size_error_head:
    NOT_EXC_SIZE ON SIZE ERROR { cg_exc_begin(true); }
  | NOT_EXC_SIZE SIZE ERROR { cg_exc_begin(true); }
;

size_error_clause:
    size_error_head statement_list { cg_exc_end(); }
;

not_size_error_clause:
    not_size_error_head statement_list { cg_exc_end(); }
;

size_error_clauses:
    size_error_clause
  | not_size_error_clause
  | size_error_clause not_size_error_clause
;

move_statement:
    MOVE value TO identifier_list
    {
        sem_check_var_exists($2);
        sem_check_var_exists($4);
        cg_move($2, $4);
        free($2); free($4);
    }
  | MOVE ALL value TO identifier_list
    {
        sem_check_var_exists($3);
        sem_check_var_exists($5);
        cg_move_all($3, $5);
        free($3); free($5);
    }
  | MOVE CORRESPONDING value TO identifier_list
  {
      sem_check_var_exists($3);
      sem_check_var_exists($5);
      cg_move_corr($3, $5);
      free($3); free($5);
  }
;

identifier_list:
    identifier_reference { $$ = $1; }
  | identifier_list identifier_reference
    {
        char *temp = realloc($1, strlen($1) + strlen($2) + 2);
        strcat(temp, " ");
        strcat(temp, $2);
        $$ = temp;
        free($2);
    }
  | identifier_list COMMA identifier_reference
    {
        char *temp = realloc($1, strlen($1) + strlen($3) + 2);
        strcat(temp, " ");
        strcat(temp, $3);
        $$ = temp;
        free($3);
    }
;

accept_from_fmt:
    %empty { $$ = NULL; }
  | IDENTIFIER { $$ = $1; }
;

accept_statement:
  ACCEPT identifier_reference
  {
      sem_check_var_exists($2);
      cg_accept($2);
      free($2);
  }
  | ACCEPT identifier_reference FROM IDENTIFIER accept_from_fmt
    {
        sem_check_var_exists($2);
        cg_accept_from($2, $4, $5);
        free($2); free($4); free($5);
    }
  | ACCEPT identifier_reference display_at_clause
  {
      sem_check_var_exists($2);
      cg_accept($2);
      free($2);
  }
;

search_head:
    SEARCH IDENTIFIER { sem_check_var_exists($2); cg_search_start($2, false); free($2); }
  | SEARCH ALL IDENTIFIER { sem_check_var_exists($3); cg_search_start($3, true); free($3); }
;

search_at_end:
    %empty
  | AT END { cg_search_at_end_begin(); } statement_list { cg_search_at_end_end(); }
;

search_when:
    WHEN { cg_search_when_begin(); } condition { cg_search_when_cond(); }
    statement_list { cg_search_when_end(); }
;

search_whens:
    search_when
  | search_whens search_when
;

search_statement:
    search_head search_at_end search_whens END_SEARCH { cg_search_end(); }
;

value_list:
    value { $$ = $1; }
  | value_list value
    {
        char *temp = realloc($1, strlen($1) + strlen($2) + 2);
        strcat(temp, " ");
        strcat(temp, $2);
        $$ = temp;
        free($2);
    }
  | value_list COMMA value
    {
        char *temp = realloc($1, strlen($1) + strlen($3) + 2);
        strcat(temp, " ");
        strcat(temp, $3);
        $$ = temp;
        free($3);
    }
;

arith_body:
    ADD value_list TO identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_add($2, $4, NULL, $5);
        free($2); free($4);
    }
  | ADD value_list TO identifier_list GIVING identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_add($2, $4, $6, $7);
        free($2); free($4); free($6);
    }
  | ADD value_list GIVING identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_add($2, NULL, $4, $5);
        free($2); free($4);
    }
  | ADD CORRESPONDING value TO identifier_reference optional_rounded
    {
        sem_check_var_exists($3); sem_check_var_exists($5);
        cg_add_corr($3, $5, $6);
        free($3); free($5);
    }
  | SUBTRACT CORRESPONDING value FROM identifier_reference optional_rounded
    {
        sem_check_var_exists($3); sem_check_var_exists($5);
        cg_subtract_corr($3, $5, $6);
        free($3); free($5);
    }
  | SUBTRACT value_list FROM identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_subtract($2, $4, NULL, $5);
        free($2); free($4);
    }
  | SUBTRACT value_list FROM identifier_list GIVING identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_subtract($2, $4, $6, $7);
        free($2); free($4); free($6);
    }
  | MULTIPLY value BY identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_multiply($2, $4, NULL, $5);
        free($2); free($4);
    }
  | MULTIPLY value BY identifier_list GIVING identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_multiply($2, $4, $6, $7);
        free($2); free($4); free($6);
    }
  | DIVIDE value BY value GIVING identifier_list optional_rounded REMAINDER identifier_reference
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6); sem_check_numeric($9);
        cg_divide($2, $4, $6, $9, false, $7);
        free($2); free($4); free($6); free($9);
    }
  | DIVIDE value BY value GIVING identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_divide($2, $4, $6, NULL, false, $7);
        free($2); free($4); free($6);
    }
  | DIVIDE value INTO identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_divide($2, $4, NULL, NULL, true, $5);
        free($2); free($4);
    }
  | DIVIDE value INTO value GIVING identifier_list optional_rounded
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_divide($2, $4, $6, NULL, true, $7);
        free($2); free($4); free($6);
    }
  | DIVIDE value INTO value GIVING identifier_list optional_rounded REMAINDER identifier_reference
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6); sem_check_numeric($9);
        cg_divide($2, $4, $6, $9, true, $7);
        free($2); free($4); free($6); free($9);
    }
;

arithmetic_statement:
    arith_body { cg_arith_flush(); }
  | arith_body size_error_clauses
;

subscript:
    IDENTIFIER { sem_check_numeric($1); $$ = $1; }
  | NUMERIC { $$ = $1; }
  | subscript PLUS subscript
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s + %s", $1, $3);
        free($1); free($3);
    }
  | subscript MINUS subscript
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s - %s", $1, $3);
        free($1); free($3);
    }
;

identifier_reference:
    IDENTIFIER { $$ = $1; }
  | IDENTIFIER OF IDENTIFIER
    {
        $$ = malloc(strlen($1) + strlen($3) + 5);
        sprintf($$, "%s OF %s", $1, $3);
        free($1); free($3);
    }
  | IDENTIFIER LPARENTHESIS subscript RPARENTHESIS
    {
        $$ = malloc(strlen($1) + strlen($3) + 3);
        sprintf($$, "%s(%s)", $1, $3);
        free($1); free($3);
    }
  | IDENTIFIER LPARENTHESIS subscript COLON subscript RPARENTHESIS
    {
        $$ = malloc(strlen($1) + strlen($3) + strlen($5) + 4);
        sprintf($$, "%s(%s:%s)", $1, $3, $5);
        free($1); free($3); free($5);
    }
  | IDENTIFIER LPARENTHESIS subscript COLON RPARENTHESIS
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s(%s:)", $1, $3);
        free($1); free($3);
    }
  | IDENTIFIER LPARENTHESIS subscript COMMA subscript RPARENTHESIS
    {
        $$ = malloc(strlen($1) + strlen($3) + strlen($5) + 4);
        sprintf($$, "%s(%s,%s)", $1, $3, $5);
        free($1); free($3); free($5);
    }
  | IDENTIFIER LPARENTHESIS subscript RPARENTHESIS LPARENTHESIS subscript COLON subscript RPARENTHESIS
    {
        $$ = malloc(strlen($1) + strlen($3) + strlen($6) + strlen($8) + 6);
        sprintf($$, "%s(%s)(%s:%s)", $1, $3, $6, $8);
        free($1); free($3); free($6); free($8);
    }
;

stop_statement:
    STOP RUN { cg_stop_run(); }
  | GOBACK { cg_goback(); }
;

%%

void yyerror(const char *s) {
    if (currentToken > 0 && currentToken <= tokens.length) {
        struct Token t = tokens.items[currentToken - 1];
        fprintf(stderr, "Syntax error at line %d, col %d near '%s' (%s): %s\n",
                t.line, t.column, t.lexeme, t.tokencategory, s);
    } else {
        fprintf(stderr, "Syntax error: %s\n", s);
    }
}

/* lex, parse and generate one program; subprograms are appended to the same output */
static bool compile_program(const char *path, bool is_subprogram) {
    freeTokens();
    lexer_reset();
    readCharByChar((char *)path);
    sem_init();
    cg_begin_program(path, is_subprogram);

    int result = yyparse();
    int sem_errs = sem_finalize();

    sem_free();
    freeTokens();

    if (result == 0 && sem_errs == 0) {
        cg_end_program();
        return true;
    }
    fprintf(stderr, "Compilation of %s failed (syntax=%d, semantic_errors=%d).\n",
            path, result, sem_errs);
    cg_abort_program();
    return false;
}

int main(int argc, char *argv[]) {
    if (argc < 2 || argc > 3) {
        fprintf(stderr, "Usage: %s <file.cbl> [output.asm]\n", argv[0]);
        return EXIT_FAILURE;
    }

    const char *out_file = (argc == 3) ? argv[2] : "output.asm";

    yydebug = 0;
    cg_init();

    if (!compile_program(argv[1], false)) {
        cg_free();
        return EXIT_FAILURE;
    }

    /* COBOL subprograms called by the program (CALL 'NAME') found next to it */
    const char *sub;
    while ((sub = cg_next_subprogram()) != NULL) {
        if (!compile_program(sub, true))
            fprintf(stderr, "Warning: CALLs to %s will fail at run time.\n", sub);
    }

    if (cg_write_file(out_file) == 0) {
        printf("MIPS code generated successfully: %s\n", out_file);
        cg_free();
        return EXIT_SUCCESS;
    }

    fprintf(stderr, "Compilation failed.\n");
    cg_free();
    return EXIT_FAILURE;
}
