%define parse.trace
%expect 180

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../lexer/lexer.h"
#include "../semantic/semantic.h"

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

%type <sval> value data_level picture initial_value
%type <sval> identifier_list identifier_reference value_list
%type <sval> expression display_argument display_arguments subscript
%type <ival> read_modifiers table_clause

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
    DECIMAL_POINT IS COMMA
  | DECIMAL_POINT COMMA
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
        free($2);
    }
;

assign_target:
    IDENTIFIER { free($1); }
  | ALPHANUMERIC { free($1); }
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

open_item:
    OUTPUT IDENTIFIER { sem_check_file_exists($2); free($2); }
  | INPUT IDENTIFIER { sem_check_file_exists($2); free($2); }
  | EXTEND IDENTIFIER { sem_check_file_exists($2); free($2); }
  | IO IDENTIFIER { sem_check_file_exists($2); free($2); }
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

table_clause:
    %empty { $$ = 1; }
  | OCCURS NUMERIC TIMES { $$ = atoi($2); free($2); }
  | OCCURS NUMERIC TIMES INDEXED BY IDENTIFIER { $$ = atoi($2); free($2); free($6); }
;

usage_clause:
    %empty
  | COMP
;

data_declaration:
    data_level IDENTIFIER table_clause DOT
    {
        sem_declare_group(atoi($1), $2, $3);
        free($1);
        free($2);
    }
  | data_level IDENTIFIER picture usage_clause initial_value table_clause DOT
    {
        sem_declare_var(atoi($1), $2, $3, $6);
        free($1);
        free($2);
        free($3);
        free($5);
    }
  | data_level IDENTIFIER picture usage_clause table_clause DOT
    {
        sem_declare_var(atoi($1), $2, $3, $5);
        free($1);
        free($2);
        free($3);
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
    VALUE value { $$ = $2; }
  | VALUE IS value { $$ = $3; }
  | VALUES value { $$ = $2; }
;

expression:
    value
    {
        sem_check_numeric($1);
        $$ = $1;
    }
  | LPARENTHESIS expression RPARENTHESIS { $$ = $2; }
  | expression PLUS expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s + %s", $1, $3);
        free($1); free($3);
    }
  | expression MINUS expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s - %s", $1, $3);
        free($1); free($3);
    }
  | expression MULTIPLY_OP expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s * %s", $1, $3);
        free($1); free($3);
    }
  | expression DIVIDE_OP expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        sprintf($$, "%s / %s", $1, $3);
        free($1); free($3);
    }
  | expression POWER expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 5);
        sprintf($$, "%s ** %s", $1, $3);
        free($1); free($3);
    }
;

procedure_division:
    PROCEDURE DIVISION procedure_using DOT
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
    PARAGRAPH_NAME DOT { sem_declare_paragraph($1); free($1); }
  | PARAGRAPH_NAME SECTION DOT { sem_declare_paragraph($1); free($1); }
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
;

exit_statement:
    EXIT_TOKEN optional_dot
;

continue_statement:
    CONTINUE optional_dot
;

goto_statement:
    GO TO PARAGRAPH_NAME optional_dot { sem_register_paragraph_call($3); free($3); }
;

initialize_statement:
    INITIALIZE identifier_list initialize_replacing optional_dot
    {
        sem_check_var_exists($2);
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
  | USING identifier_list { free($2); }
;

read_statement:
    READ IDENTIFIER read_modifiers read_at_end_clauses END_READ optional_dot
    {
        sem_check_file_exists($2);
        free($2);
    }
  | READ IDENTIFIER read_modifiers optional_dot
    {
        sem_check_file_exists($2);
        free($2);
    }
  | READ IDENTIFIER read_modifiers invalid_key_clauses
    {
        sem_check_file_exists($2);
        free($2);
    }
;

read_at_end_clauses:
    at_end_clause
  | not_at_end_clause
  | at_end_clause not_at_end_clause
;

at_end_clause:
    AT END statement_list
  | END statement_list
;

not_at_end_clause:
    NOT AT END statement_list
  | NOT END statement_list
;

read_modifiers:
    %empty { $$ = 0; }
  | read_modifiers INTO IDENTIFIER { sem_check_var_exists($3); free($3); $$ = 1; }
  | read_modifiers RECORD { $$ = $1; }
  | read_modifiers KEY IDENTIFIER { sem_check_var_exists($3); free($3); $$ = $1; }
  | read_modifiers KEY IS IDENTIFIER { sem_check_var_exists($4); free($4); $$ = $1; }
;

write_statement:
    WRITE IDENTIFIER optional_dot { sem_check_var_exists($2); free($2); }
  | WRITE IDENTIFIER FROM value optional_dot { sem_check_var_exists($2); sem_check_var_exists($4); free($2); free($4); }
  | WRITE IDENTIFIER invalid_key_clauses { sem_check_var_exists($2); free($2); }
  | WRITE IDENTIFIER FROM value invalid_key_clauses { sem_check_var_exists($2); sem_check_var_exists($4); free($2); free($4); }
;

invalid_key_clauses:
    INVALID KEY statement_list
  | NOT INVALID KEY statement_list
  | INVALID KEY statement_list NOT INVALID KEY statement_list
;

start_statement:
    START IDENTIFIER start_key optional_dot { sem_check_file_exists($2); free($2); }
  | START IDENTIFIER start_key invalid_key_clauses { sem_check_file_exists($2); free($2); }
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

evaluate_statement:
    EVALUATE value when_clauses END_EVALUATE optional_dot
    {
        sem_check_var_exists($2);
        free($2);
    }
;

when_clauses:
    when_clause
  | when_clauses when_clause
;

when_clause:
    WHEN value statement_list { free($2); }
  | WHEN LESS value statement_list { free($3); }
  | WHEN GREATER value statement_list { free($3); }
  | WHEN IS NOT NUMERIC_KW statement_list
  | WHEN IS NUMERIC_KW statement_list
  | WHEN NOT NUMERIC_KW statement_list
  | WHEN NUMERIC_KW statement_list
  | WHEN OTHER statement_list
;

close_statement:
    CLOSE identifier_list optional_dot { sem_check_file_exists($2); free($2); }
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

compute_statement:
    COMPUTE identifier_reference EQUAL expression optional_dot
    {
        sem_check_numeric($2);
        free($2); free($4);
    }
;

set_statement:
    SET identifier_reference TO value optional_dot
    {
        sem_check_var_exists($2);
        sem_check_var_exists($4);
        free($2); free($4);
    }
;

if_statement:
    IF condition statement_list %prec IF_WITHOUT_ELSE
  | IF condition statement_list ELSE statement_list
  | IF condition statement_list END_IF optional_dot
  | IF condition statement_list ELSE statement_list END_IF optional_dot
;

statement_list:
    %empty
  | statement_list statement
;

display_statement:
    DISPLAY display_arguments optional_dot { free($2); }
  | DISPLAY display_arguments WITH NO ADVANCING optional_dot { free($2); }
;

perform_statement:
    PERFORM PARAGRAPH_NAME optional_dot
    {
        sem_register_paragraph_call($2);
        free($2);
    }
  | PERFORM PARAGRAPH_NAME UNTIL condition optional_dot
    {
        sem_register_paragraph_call($2);
        free($2);
    }
  | PERFORM PARAGRAPH_NAME VARYING identifier_reference FROM value BY value UNTIL condition optional_dot
    {
        sem_register_paragraph_call($2);
        sem_check_numeric($4);
        free($2); free($4); free($6); free($8);
    }
  | PERFORM VARYING identifier_reference FROM value BY value UNTIL condition statement_list END_PERFORM optional_dot
    {
        sem_check_numeric($3);
        free($3); free($5); free($7);
    }
;

condition:
    LPARENTHESIS condition RPARENTHESIS
  | condition AND condition
  | condition OR condition
  | condition OR value { sem_check_var_exists($3); free($3); }
  | value EQUAL value { sem_check_var_exists($1); sem_check_var_exists($3); free($1); free($3); }
  | value NOT EQUAL value { sem_check_var_exists($1); sem_check_var_exists($4); free($1); free($4); }
  | value GREATERTHAN value { sem_check_var_exists($1); sem_check_var_exists($3); free($1); free($3); }
  | value GREATER THAN value { sem_check_var_exists($1); sem_check_var_exists($4); free($1); free($4); }
  | value GREATER value { sem_check_var_exists($1); sem_check_var_exists($3); free($1); free($3); }
  | value LESS value { sem_check_var_exists($1); sem_check_var_exists($3); free($1); free($3); }
  | value EQUALORLESS value { sem_check_var_exists($1); sem_check_var_exists($3); free($1); free($3); }
  | value EQUALORGREATER value { sem_check_var_exists($1); sem_check_var_exists($3); free($1); free($3); }
  | value IS NUMERIC_KW { sem_check_var_exists($1); free($1); }
  | value IS NOT NUMERIC_KW { sem_check_var_exists($1); free($1); }
;

optional_dot:
    DOT
  | %empty
;

display_arguments:
    display_argument { $$ = $1; }
  | display_arguments display_argument { $$ = $1; free($2); }
;

display_argument:
    value { sem_check_var_exists($1); $$ = $1; }
;

on_size_error:
    ON SIZE ERROR DISPLAY display_arguments { free($5); }
;

move_statement:
    MOVE value TO identifier_list optional_dot
    {
        sem_check_var_exists($2);
        sem_check_var_exists($4);
        free($2); free($4);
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

accept_statement:
    ACCEPT identifier_reference optional_dot { sem_check_var_exists($2); free($2); }
;

search_statement:
    SEARCH IDENTIFIER search_clauses END_SEARCH optional_dot
    {
        sem_check_var_exists($2);
        free($2);
    }
;

search_clauses:
    AT END display_statement
    WHEN condition statement_list
;

value:
    NUMERIC { $$ = $1; }
  | ALPHANUMERIC { $$ = $1; }
  | identifier_reference { $$ = $1; }
  | ZERO { $$ = strdup("ZERO"); }
  | ZEROS { $$ = strdup("ZEROS"); }
  | ZEROES { $$ = strdup("ZEROES"); }
  | SPACE { $$ = strdup("SPACE"); }
  | SPACES { $$ = strdup("SPACES"); }
  | LENGTH OF identifier_reference { sem_check_var_exists($3); free($3); $$ = strdup("0"); }
  | FUNCTION IDENTIFIER LPARENTHESIS identifier_reference RPARENTHESIS
    {
        sem_check_var_exists($4);
        $$ = malloc(strlen($2) + strlen($4) + 11);
        sprintf($$, "FUNCTION %s(%s)", $2, $4);
        free($2); free($4);
    }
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
;

arithmetic_statement:
    ADD value_list TO identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        free($2); free($4);
    }
  | ADD value_list TO identifier_list GIVING identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        free($2); free($4); free($6);
    }
  | ADD value_list GIVING identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        free($2); free($4);
    }
  | ADD value_list TO identifier_list on_size_error optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        free($2); free($4);
    }
  | SUBTRACT value_list FROM identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        free($2); free($4);
    }
  | SUBTRACT value_list FROM identifier_list GIVING identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        free($2); free($4); free($6);
    }
  | MULTIPLY value BY identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4);
        free($2); free($4);
    }
  | MULTIPLY value BY identifier_list GIVING identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        free($2); free($4); free($6);
    }
  | DIVIDE value BY value GIVING identifier_list REMAINDER identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6); sem_check_numeric($8);
        free($2); free($4); free($6); free($8);
    }
  | DIVIDE value INTO identifier_reference GIVING identifier_list optional_dot
    {
        sem_check_numeric($2); sem_check_numeric($4); sem_check_numeric($6);
        free($2); free($4); free($6);
    }
;

subscript:
    IDENTIFIER { sem_check_numeric($1); $$ = $1; }
  | NUMERIC { $$ = $1; }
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
    STOP RUN optional_dot
  | GOBACK optional_dot
;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax error: %s\n", s);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <file.cbl>\n", argv[0]);
        return EXIT_FAILURE;
    }

    readCharByChar(argv[1]);
    sem_init();

    yydebug = 0;

    int result = yyparse();
    int sem_errs = sem_finalize();

    freeTokens();

    if (result == 0 && sem_errs == 0) {
        sem_print_table();
        printf("Syntax and semantic analysis succeeded!\n");
        sem_free();
        return EXIT_SUCCESS;
    }

    fprintf(stderr, "Analysis failed (syntax=%d, semantic_errors=%d).\n", result, sem_errs);
    sem_free();
    return EXIT_FAILURE;
}