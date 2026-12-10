%define parse.trace

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../lexer/lexer.h"
#include "../semantic/semantic.h"
#include "../codegen/codegen.h"

extern struct TokenList tokens;
extern size_t currentToken;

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
%type <sval> func_expr
%type <sval> func_args
%type <ival> occurs_nonempty
%type <sval> literal_val para_ref
%type <sval> value data_level picture initial_value initial_value_list assign_target
%type <sval> identifier_list identifier_reference value_list cond_val
%type <sval> expression display_argument display_arguments subscript
%type <sval> read_modifiers read_head perform_until_head perform_para_varying_head
%type <ival> table_clause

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
    DECIMAL_POINT IS COMMA
  | DECIMAL_POINT COMMA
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
    ALTER para_ref TO PROCEED TO para_ref optional_dot
    {
        sem_register_paragraph_call($2);
        sem_register_paragraph_call($6);
        free($2); free($6);
    }
  | ALTER para_ref TO para_ref optional_dot
    {
        sem_register_paragraph_call($2);
        sem_register_paragraph_call($4);
        free($2); free($4);
    }
;

unstring_delim_opt:
    %empty
  | ALL
;

unstring_delims:
    unstring_delim_opt value { free($2); }
  | unstring_delims OR unstring_delim_opt value { free($4); }
;

unstring_statement:
    UNSTRING value DELIMITED BY unstring_delims INTO identifier_list optional_dot
    {
        sem_check_var_exists($2); sem_check_var_exists($7);
        free($2); free($7);
    }
  | UNSTRING value DELIMITED BY unstring_delims INTO identifier_list END_UNSTRING optional_dot
    {
        sem_check_var_exists($2); sem_check_var_exists($7);
        free($2); free($7);
    }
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
        cg_declare_file($2, $5);
        free($2);
        free($5);
    }
;

assign_target:
    IDENTIFIER { $$ = $1; }
  | ALPHANUMERIC { $$ = $1; }
;

select_options:
    %empty
  | select_options ORGANIZATION INDEXED
  | select_options ORGANIZATION IS INDEXED
  | select_options ORGANIZATION SEQUENTIAL
  | select_options ORGANIZATION IS SEQUENTIAL
  | select_options ORGANIZATION LINE SEQUENTIAL
  | select_options ORGANIZATION IS LINE SEQUENTIAL
  | select_options ACCESS MODE DYNAMIC
  | select_options ACCESS MODE IS DYNAMIC
  | select_options ACCESS MODE SEQUENTIAL
  | select_options ACCESS MODE IS SEQUENTIAL
  | select_options RECORD KEY IDENTIFIER { free($4); }
  | select_options RECORD KEY IS IDENTIFIER { free($5); }
  | select_options ALTERNATE RECORD KEY IDENTIFIER { free($5); }
  | select_options ALTERNATE RECORD KEY IS IDENTIFIER { free($6); }
  | select_options FILE_TOKEN STATUS IDENTIFIER { free($4); }
  | select_options FILE_TOKEN STATUS IS IDENTIFIER { free($5); }
  | select_options ALTERNATE RECORD KEY IDENTIFIER WITH DUPLICATES { free($5); }
  | select_options ALTERNATE RECORD KEY IS IDENTIFIER WITH DUPLICATES { free($6); }
;

fd_clauses:
    %empty
  | fd_clauses BLOCK CONTAINS NUMERIC RECORDS { free($4); }
  | fd_clauses RECORD CONTAINS NUMERIC CHARACTERS { free($4); }
;

open_statement:
    OPEN open_items optional_dot
;

open_items:
    open_item
  | open_items open_item
;

occurs_key_opt:
    %empty
  | ASCENDING KEY IDENTIFIER { free($3); }
  | ASCENDING KEY IS IDENTIFIER { free($4); }
  | DESCENDING KEY IDENTIFIER { free($3); }
  | DESCENDING KEY IS IDENTIFIER { free($4); }
;

occurs_indexed_opt:
    %empty
  | INDEXED BY IDENTIFIER
    {
        sem_declare_var(77, $3, "9(4)", 1);
        cg_declare_var(77, $3, NULL, 1);
        free($3);
    }
;

occurs_nonempty:
    OCCURS NUMERIC TIMES occurs_key_opt occurs_indexed_opt { $$ = atoi($2); free($2); }
  | OCCURS NUMERIC occurs_key_opt occurs_indexed_opt { $$ = atoi($2); free($2); }
;

table_clause:
    %empty { $$ = 1; }
  | occurs_nonempty { $$ = $1; }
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
;

file_section:
    FILE_TOKEN SECTION DOT file_descriptions
;

file_descriptions:
    %empty
  | file_descriptions file_description
;

file_description:
    FD IDENTIFIER fd_clauses DOT data_declarations
    {
        sem_check_file_exists($2);
        free($2);
    }
  | SD IDENTIFIER fd_clauses DOT data_declarations
    {
        sem_check_file_exists($2);
        free($2);
    }
;

sort_key_clause:
    %empty
  | ON ASCENDING KEY sort_key_list
  | ON ASCENDING KEY IS sort_key_list
  | ON DESCENDING KEY sort_key_list
  | ON DESCENDING KEY IS sort_key_list
  | ASCENDING KEY sort_key_list
  | ASCENDING KEY IS sort_key_list
  | DESCENDING KEY sort_key_list
  | DESCENDING KEY IS sort_key_list
;

sort_key_list:
    identifier_reference { sem_check_var_exists($1); free($1); }
  | sort_key_list identifier_reference { sem_check_var_exists($2); free($2); }
;

sort_io_clause:
    USING IDENTIFIER GIVING IDENTIFIER
    {
        sem_check_file_exists($2);
        sem_check_file_exists($4);
        free($2); free($4);
    }
  | USING IDENTIFIER { sem_check_file_exists($2); free($2); }
  | GIVING IDENTIFIER { sem_check_file_exists($2); free($2); }
;

sort_statement:
    SORT IDENTIFIER sort_key_clause sort_io_clause optional_dot
    {
        sem_check_file_exists($2);
        free($2);
    }
;

working_storage_section:
    WORKING_STORAGE SECTION DOT data_declarations
;

local_storage_section:
    LOCAL_STORAGE SECTION DOT data_declarations
;

linkage_section:
    LINKAGE SECTION DOT data_declarations
;

data_declarations:
    %empty
  | data_declarations data_declaration
  | data_declarations copy_statement
;

copy_statement:
    COPY IDENTIFIER DOT { sem_register_copybook($2); free($2); }
;

redefines_clause:
    %empty
  | REDEFINES IDENTIFIER { free($2); }
;

usage_clause:
    %empty
  | COMP
  | USAGE COMP
  | USAGE IS COMP
;

data_declaration:
    data_level IDENTIFIER redefines_clause table_clause DOT
    {
        sem_declare_group(atoi($1), $2, $4);
        cg_declare_group(atoi($1), $2, $4);
        free($1);
        free($2);
    }
  | data_level IDENTIFIER redefines_clause initial_value DOT
    {
        sem_declare_var(atoi($1), $2, "X", 1);
        cg_declare_var(atoi($1), $2, $4, 1);
        free($1);
        free($2);
        free($4);
    }
  | data_level IDENTIFIER redefines_clause picture usage_clause initial_value table_clause DOT
    {
        sem_declare_var(atoi($1), $2, $4, $7);
        cg_declare_var(atoi($1), $2, $6, $7);
        free($1);
        free($2);
        free($4);
        free($6);
    }
  | data_level IDENTIFIER redefines_clause picture usage_clause table_clause DOT
    {
        sem_declare_var(atoi($1), $2, $4, $6);
        cg_declare_var(atoi($1), $2, NULL, $6);
        free($1);
        free($2);
        free($4);
    }
  | data_level IDENTIFIER redefines_clause occurs_nonempty picture usage_clause DOT
  {
      sem_declare_var(atoi($1), $2, $5, $4);
      cg_declare_var(atoi($1), $2, NULL, $4);
      free($1); free($2); free($5);
  }
  | data_level IDENTIFIER redefines_clause occurs_nonempty picture usage_clause initial_value DOT
    {
        sem_declare_var(atoi($1), $2, $5, $4);
        cg_declare_var(atoi($1), $2, $7, $4);
        free($1); free($2); free($5); free($7);
    }
;

data_level:
    NUMERIC { $$ = $1; }
;

picture:
    PIC PIC_STRING { $$ = $2; }
  | PICTURE PIC_STRING { $$ = $2; }
;

initial_value:
    VALUE initial_value_list { $$ = $2; }
  | VALUE IS initial_value_list { $$ = $3; }
  | VALUES initial_value_list { $$ = $2; }
  | VALUE ALL value { $$ = $3; }
  | VALUE IS ALL value { $$ = $4; }
;

initial_value_list:
    value { $$ = $1; }
  | initial_value_list value { $$ = $1; free($2); }
  | initial_value_list COMMA value { $$ = $1; free($3); }
  | initial_value_list THRU value { $$ = $1; free($3); }
;

expression:
    value
    {
        sem_check_numeric($1);
        cg_expr_push($1);
        $$ = $1;
    }
  | LPARENTHESIS expression RPARENTHESIS { $$ = $2; }
  | expression PLUS expression { cg_expr_op('+'); free($3); $$ = $1; }
  | expression MINUS expression { cg_expr_op('-'); free($3); $$ = $1; }
  | expression MULTIPLY_OP expression { cg_expr_op('*'); free($3); $$ = $1; }
  | expression DIVIDE_OP expression { cg_expr_op('/'); free($3); $$ = $1; }
  | expression POWER expression { cg_expr_op('^'); free($3); $$ = $1; }
;

procedure_division:
    PROCEDURE DIVISION procedure_using DOT { cg_procedure_start(); }
    procedure_body
;

procedure_using:
    %empty
  | USING identifier_list { free($2); }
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
    EXIT_TOKEN optional_dot { cg_exit(); }
  | EXIT_TOKEN PROGRAM optional_dot { cg_stop_run(); }
  | EXIT_TOKEN SECTION optional_dot { cg_exit(); }
  | EXIT_TOKEN PERFORM optional_dot { cg_exit(); }
  | EXIT_TOKEN IDENTIFIER optional_dot { cg_exit(); free($2); }
;

continue_statement:
    CONTINUE optional_dot
;

goto_statement:
    GO TO PARAGRAPH_NAME optional_dot
    {
        sem_register_paragraph_call($3);
        cg_goto($3);
        free($3);
    }
;

initialize_statement:
    INITIALIZE identifier_list initialize_replacing optional_dot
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
    CALL value call_using optional_dot { free($2); }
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
    value { free($1); }
  | BY IDENTIFIER value { free($2); free($3); }
  | BY VALUE value { free($3); }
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
    read_head read_at_end_clauses END_READ optional_dot { free($1); }
  | read_head optional_dot { free($1); }
  | read_head invalid_key_clauses { free($1); }
;

read_at_end_clauses:
    at_end_clause
  | not_at_end_clause
  | at_end_clause not_at_end_clause
;

at_end_head:
    AT END { cg_at_end_start(); }
  | END { cg_at_end_start(); }
;

not_at_end_head:
    NOT AT END { cg_not_at_end_start(); }
  | NOT END { cg_not_at_end_start(); }
;

at_end_clause:
    at_end_head statement_list { cg_at_end_end(); }
;

not_at_end_clause:
    not_at_end_head statement_list { cg_not_at_end_end(); }
;

read_modifiers:
    %empty { $$ = NULL; }
  | read_modifiers INTO IDENTIFIER { sem_check_var_exists($3); free($1); $$ = $3; }
  | read_modifiers RECORD { $$ = $1; }
  | read_modifiers KEY IDENTIFIER { sem_check_var_exists($3); free($3); $$ = $1; }
  | read_modifiers KEY IS IDENTIFIER { sem_check_var_exists($4); free($4); $$ = $1; }
;

write_statement:
    WRITE IDENTIFIER optional_dot { sem_check_var_exists($2); cg_write($2, NULL); free($2); }
  | WRITE IDENTIFIER FROM value optional_dot { sem_check_var_exists($2); sem_check_var_exists($4); cg_write($2, $4); free($2); free($4); }
  | WRITE IDENTIFIER invalid_key_clauses { sem_check_var_exists($2); cg_write($2, NULL); free($2); }
  | WRITE IDENTIFIER invalid_key_clauses END_WRITE optional_dot { sem_check_var_exists($2); cg_write($2, NULL); free($2); }
  | WRITE IDENTIFIER FROM value invalid_key_clauses { sem_check_var_exists($2); sem_check_var_exists($4); cg_write($2, $4); free($2); free($4); }
  | WRITE IDENTIFIER FROM value invalid_key_clauses END_WRITE optional_dot { sem_check_var_exists($2); sem_check_var_exists($4); cg_write($2, $4); free($2); free($4); }
;

invalid_key_clauses:
    INVALID KEY statement_list
  | NOT INVALID KEY statement_list
  | INVALID KEY statement_list NOT INVALID KEY statement_list
;

start_statement:
    START IDENTIFIER start_key optional_dot { sem_check_file_exists($2); free($2); }
  | START IDENTIFIER start_key invalid_key_clauses { sem_check_file_exists($2); free($2); }
  | START IDENTIFIER start_key invalid_key_clauses END_START optional_dot { sem_check_file_exists($2); free($2); }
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
    evaluate_head when_clauses END_EVALUATE optional_dot { cg_eval_end(); }
;

when_clauses:
    when_clause
  | when_clauses when_clause
;

when_head:
    WHEN value { cg_eval_when_eq($2); free($2); }
  | WHEN LESS value { cg_eval_when_lt($3); free($3); }
  | WHEN GREATER value { cg_eval_when_gt($3); free($3); }
  | WHEN IS NOT NUMERIC_KW { cg_eval_when_always(); }
  | WHEN IS NUMERIC_KW { cg_eval_when_always(); }
  | WHEN NOT NUMERIC_KW { cg_eval_when_always(); }
  | WHEN NUMERIC_KW { cg_eval_when_always(); }
  | WHEN OTHER { cg_eval_when_other(); }
;

when_clause:
    when_head statement_list { cg_eval_when_end(); }
;

close_statement:
    CLOSE identifier_list optional_dot { sem_check_file_exists($2); cg_close($2); free($2); }
;

inspect_statement:
    INSPECT value TALLYING identifier_reference tallying_clauses optional_dot
    {
        sem_check_var_exists($2);
        sem_check_numeric($4);
        free($2); free($4);
    }
  | INSPECT value REPLACING replacing_clauses optional_dot
    {
        sem_check_var_exists($2);
        free($2);
    }
  | INSPECT value CONVERTING value TO value optional_dot
    {
        sem_check_var_exists($2);
        free($2); free($4); free($6);
    }
;

replacing_clauses:
    replacing_clause
  | replacing_clauses replacing_clause
;

replacing_clause:
    FIRST value BY value { free($2); free($4); }
  | ALL value BY value { free($2); free($4); }
  | CHARACTERS BY value { free($3); }
  | ALL value BY value AFTER INITIAL value BEFORE INITIAL value { free($2); free($4); free($7); free($10); }
  | ALL value BY value AFTER INITIAL value { free($2); free($4); free($7); }
  | ALL value BY value BEFORE INITIAL value { free($2); free($4); free($7); }
;

tallying_clauses:
    tallying_clause
  | tallying_clauses tallying_clause
;

tallying_clause:
    FOR CHARACTERS
  | FOR ALL value { free($3); }
  | FOR CHARACTERS BEFORE INITIAL value { free($5); }
  | FOR CHARACTERS AFTER INITIAL value { free($5); }
  | FOR LEADING value { free($3); }
;

optional_rounded:
    %empty
  | ROUNDED
;

compute_statement:
    COMPUTE identifier_reference optional_rounded EQUAL expression optional_dot
    {
        sem_check_numeric($2);
        cg_compute_store($2);
        free($2); free($5);
    }
;

set_statement:
    SET identifier_reference TO value optional_dot
    {
        sem_check_var_exists($2);
        sem_check_var_exists($4);
        cg_move($4, $2);
        free($2); free($4);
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
  | if_head statement_list END_IF optional_dot { cg_if_end(); }
  | if_head statement_list else_head statement_list END_IF optional_dot { cg_if_end(); }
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
    DISPLAY display_arguments optional_dot { cg_display_newline(); free($2); }
  | DISPLAY display_arguments WITH NO ADVANCING optional_dot { free($2); }
  | DISPLAY display_arguments display_at_clause optional_dot { cg_display_newline(); free($2); }
  | DISPLAY display_arguments display_at_clause WITH NO ADVANCING optional_dot { free($2); }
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
    PERFORM PARAGRAPH_NAME optional_dot
    {
        sem_register_paragraph_call($2);
        cg_perform($2);
        free($2);
    }
  | perform_until_head condition optional_dot
    {
        cg_perform_until_end($1);
        free($1);
    }
  | perform_para_varying_head condition optional_dot
    {
        cg_varying_para_end($1);
        free($1);
    }
  | perform_inline_varying_cond statement_list END_PERFORM optional_dot
    {
        cg_varying_inline_end();
    }
  | perform_inline_until_cond statement_list END_PERFORM optional_dot
    {
        cg_perform_inline_until_end();
    }
;

func_expr:
    value { sem_check_var_exists($1); $$ = $1; }
  | LPARENTHESIS func_expr RPARENTHESIS { $$ = $2; }
  | func_expr PLUS func_expr { $$ = $1; free($3); }
  | func_expr MINUS func_expr { $$ = $1; free($3); }
  | func_expr MULTIPLY_OP func_expr { $$ = $1; free($3); }
  | func_expr DIVIDE_OP func_expr { $$ = $1; free($3); }
  | func_expr POWER func_expr { $$ = $1; free($3); }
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
  | LENGTH OF identifier_reference { sem_check_var_exists($3); free($3); $$ = strdup("0"); }
  | FUNCTION IDENTIFIER LPARENTHESIS identifier_reference RPARENTHESIS
    {
        sem_check_var_exists($4);
        $$ = malloc(strlen($2) + strlen($4) + 11);
        sprintf($$, "FUNCTION %s(%s)", $2, $4);
        free($2); free($4);
    }
    | NUMERIC COMMA NUMERIC
    {
        $$ = malloc(strlen($1) + strlen($3) + 2);
        sprintf($$, "%s.%s", $1, $3);
        free($1); free($3);
    }
  | FUNCTION IDENTIFIER LPARENTHESIS func_args RPARENTHESIS
    {
        $$ = malloc(strlen($2) + strlen($4) + 11);
        sprintf($$, "FUNCTION %s(%s)", $2, $4);
        free($2); free($4);
    }
  | FUNCTION IDENTIFIER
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
  | condition AND condition { cg_cond_logic("AND"); }
  | condition OR condition { cg_cond_logic("OR"); }
  | condition OR literal_val { cg_cond_or_value($3); free($3); }
  | identifier_reference { sem_check_var_exists($1); cg_cond_cmp($1, "!=", "0"); free($1); }
  | NOT identifier_reference { sem_check_var_exists($2); cg_cond_cmp($2, "==", "0"); free($2); }
  | cond_val EQUAL cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, "==", $3); free($1); free($3); }
  | cond_val EQUAL TO cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "==", $4); free($1); free($4); }
  | cond_val NOT EQUAL cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "!=", $4); free($1); free($4); }
  | cond_val NOT EQUAL TO cond_val { sem_check_var_exists($1); sem_check_var_exists($5); cg_cond_cmp($1, "!=", $5); free($1); free($5); }
  | cond_val GREATERTHAN cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, ">", $3); free($1); free($3); }
  | cond_val GREATER THAN cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, ">", $4); free($1); free($4); }
  | cond_val GREATER cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, ">", $3); free($1); free($3); }
  | cond_val NOT GREATER cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "<=", $4); free($1); free($4); }
  | cond_val NOT GREATER THAN cond_val { sem_check_var_exists($1); sem_check_var_exists($5); cg_cond_cmp($1, "<=", $5); free($1); free($5); }
  | cond_val LESS cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, "<", $3); free($1); free($3); }
  | cond_val LESS THAN cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, "<", $4); free($1); free($4); }
  | cond_val NOT LESS cond_val { sem_check_var_exists($1); sem_check_var_exists($4); cg_cond_cmp($1, ">=", $4); free($1); free($4); }
  | cond_val NOT LESS THAN cond_val { sem_check_var_exists($1); sem_check_var_exists($5); cg_cond_cmp($1, ">=", $5); free($1); free($5); }
  | cond_val EQUALORLESS cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, "<=", $3); free($1); free($3); }
  | cond_val EQUALORGREATER cond_val { sem_check_var_exists($1); sem_check_var_exists($3); cg_cond_cmp($1, ">=", $3); free($1); free($3); }
  | cond_val IS NUMERIC_KW { sem_check_var_exists($1); cg_cond_is_numeric($1, false); free($1); }
  | cond_val IS NOT NUMERIC_KW { sem_check_var_exists($1); cg_cond_is_numeric($1, true); free($1); }
  | condition AND literal_val { cg_cond_logic("AND"); cg_cond_or_value($3); free($3); }
  | condition AND NOT literal_val { cg_cond_logic("AND"); cg_cond_or_value($4); free($4); }
  | condition OR NOT literal_val { cg_cond_logic("OR"); cg_cond_or_value($4); free($4); }
;

optional_dot:
    DOT
  | %empty
;

display_arguments:
    display_argument { $$ = $1; }
  | display_arguments display_argument { $$ = $1; free($2); }
  | display_arguments COMMA display_argument { $$ = $1; free($3); }
;

display_argument:
    value
    {
        sem_check_var_exists($1);
        cg_display_item($1);
        $$ = $1;
    }
;

size_error_kw:
    ON SIZE ERROR
  | SIZE ERROR
;

not_size_error_kw:
    NOT ON SIZE ERROR
  | NOT SIZE ERROR
;

on_size_error:
    size_error_kw statement_list
  | not_size_error_kw statement_list
  | size_error_kw statement_list not_size_error_kw statement_list
;

move_statement:
    MOVE value TO identifier_list optional_dot
    {
        sem_check_var_exists($2);
        sem_check_var_exists($4);
        cg_move($2, $4);
        free($2); free($4);
    }
  | MOVE ALL value TO identifier_list optional_dot
    {
        sem_check_var_exists($3);
        sem_check_var_exists($5);
        cg_move($3, $5);
        free($3); free($5);
    }
  | MOVE CORRESPONDING value TO identifier_list optional_dot
  {
      sem_check_var_exists($3);
      sem_check_var_exists($5);
      cg_move($3, $5);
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
    %empty
  | IDENTIFIER { free($1); }
;

accept_statement:
  ACCEPT identifier_reference optional_dot
  {
      sem_check_var_exists($2);
      cg_accept($2);
      free($2);
  }
  | ACCEPT identifier_reference FROM IDENTIFIER accept_from_fmt optional_dot
    {
        sem_check_var_exists($2);
        cg_accept($2);
        free($2); free($4);
    }
  | ACCEPT identifier_reference display_at_clause optional_dot
  {
      sem_check_var_exists($2);
      cg_accept($2);
      free($2);
  }
;

search_statement:
    SEARCH IDENTIFIER search_clauses END_SEARCH optional_dot
    {
        sem_check_var_exists($2);
        free($2);
    }
  | SEARCH ALL IDENTIFIER search_clauses END_SEARCH optional_dot
    {
        sem_check_var_exists($3);
        free($3);
    }
;

search_clauses:
    AT END statement_list
    WHEN condition { cg_pop_discard(); } statement_list
  | WHEN condition { cg_pop_discard(); } statement_list
;


value_list:
    value { $$ = strdup($1); free($1); }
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

arithmetic_statement:
    ADD value_list TO identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_add($2, $4, NULL);
        free($2); free($4);
    }
  | ADD value_list TO identifier_list GIVING identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_add($2, $4, $6);
        free($2); free($4); free($6);
    }
  | ADD value_list GIVING identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_add($2, NULL, $4);
        free($2); free($4);
    }
  | ADD value_list TO identifier_list optional_rounded on_size_error optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_add($2, $4, NULL);
        free($2); free($4);
    }
  | ADD CORRESPONDING value TO identifier_list optional_rounded optional_dot
    {
        sem_check_var_exists($3); sem_check_var_exists($5);
        cg_add($3, $5, NULL);
        free($3); free($5);
    }
  | SUBTRACT CORRESPONDING value FROM identifier_list optional_rounded optional_dot
    {
        sem_check_var_exists($3); sem_check_var_exists($5);
        cg_subtract($3, $5, NULL);
        free($3); free($5);
    }
  | SUBTRACT value_list FROM identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_subtract($2, $4, NULL);
        free($2); free($4);
    }
  | SUBTRACT value_list FROM identifier_list optional_rounded on_size_error optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_subtract($2, $4, NULL);
        free($2); free($4);
    }
  | SUBTRACT value_list FROM identifier_list GIVING identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_subtract($2, $4, $6);
        free($2); free($4); free($6);
    }
  | SUBTRACT value_list FROM identifier_list GIVING identifier_list optional_rounded on_size_error optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_subtract($2, $4, $6);
        free($2); free($4); free($6);
    }
  | MULTIPLY value BY identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_multiply($2, $4, NULL);
        free($2); free($4);
    }
  | MULTIPLY value BY identifier_list GIVING identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_multiply($2, $4, $6);
        free($2); free($4); free($6);
    }
  | DIVIDE value BY value GIVING identifier_list optional_rounded REMAINDER identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6); sem_check_numeric($9);
        cg_divide($2, $4, $6, $9, false);
        free($2); free($4); free($6); free($9);
    }
  | DIVIDE value BY value GIVING identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_divide($2, $4, $6, NULL, false);
        free($2); free($4); free($6);
    }
  | DIVIDE value INTO identifier_reference optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        cg_divide($2, $4, $4, NULL, true);
        free($2); free($4);
    }
  | DIVIDE value INTO identifier_reference GIVING identifier_list optional_rounded optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        cg_divide($2, $4, $6, NULL, true);
        free($2); free($4); free($6);
    }
  | DIVIDE value INTO identifier_reference GIVING identifier_list optional_rounded REMAINDER identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6); sem_check_numeric($9);
        cg_divide($2, $4, $6, $9, true);
        free($2); free($4); free($6); free($9);
    }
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
  | IDENTIFIER LPARENTHESIS subscript COMMA subscript RPARENTHESIS
    {
        $$ = malloc(strlen($1) + strlen($3) + strlen($5) + 4);
        sprintf($$, "%s(%s,%s)", $1, $3, $5);
        free($1); free($3); free($5);
    }
;

stop_statement:
    STOP RUN optional_dot { cg_stop_run(); }
  | GOBACK optional_dot { cg_stop_run(); }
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

int main(int argc, char *argv[]) {
    if (argc < 2 || argc > 3) {
        fprintf(stderr, "Usage: %s <file.cbl> [output.asm]\n", argv[0]);
        return EXIT_FAILURE;
    }

    const char *out_file = (argc == 3) ? argv[2] : "output.asm";

    readCharByChar(argv[1]);
    sem_init();
    cg_init();

    yydebug = 0;

    int result = yyparse();
    int sem_errs = sem_finalize();

    freeTokens();

    if (result == 0 && sem_errs == 0) {
        if (cg_write_file(out_file) == 0) {
            printf("MIPS code generated successfully: %s\n", out_file);
            cg_free();
            sem_free();
            return EXIT_SUCCESS;
        }
    }

    fprintf(stderr, "Compilation failed (syntax=%d, semantic_errors=%d).\n", result, sem_errs);
    cg_free();
    sem_free();
    return EXIT_FAILURE;
}