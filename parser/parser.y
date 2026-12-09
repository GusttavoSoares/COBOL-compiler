
%define parse.trace

%expect 112

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../lexer/lexer.h"


int yylex(void);
void yyerror(const char *s);
%}

%union {
    int ival;
    float fval;
    char *sval;
}

%left PLUS MINUS
%left MULTIPLY_OP DIVIDE_OP
%right POWER

%token IDENTIFICATION
%token ENVIRONMENT
%token DATA
%token PROCEDURE
%token DIVISION
%token SECTION

%token PROGRAM_ID

%token CONFIGURATION
%token INPUT_OUTPUT
%token FILE_TOKEN
%token WORKING_STORAGE
%token LOCAL_STORAGE
%token LINKAGE
%token SCREEN
%token SOURCE_COMPUTER
%token OBJECT_COMPUTER
%token SPECIAL_NAMES
%token FILE_CONTROL
%token IO_CONTROL
%token SELECT
%token ASSIGN
%token OF
%token FD
%token OR
%token PIC
%token PICTURE
%token VALUE
%token VALUES

%token DISPLAY
%token ACCEPT
%token MOVE
%token TO
%token PERFORM
%token VARYING
%token FROM
%token FOR
%token BY
%token UNTIL
%token TIMES
%token END_PERFORM
%token IF
%token THEN
%token ELSE
%token END_IF

%token ADD
%token SUBTRACT
%token MULTIPLY
%token DIVIDE
%token COMPUTE
%token GIVING
%token INTO

%token STOP
%token RUN
%token GOBACK
%token END

%token PROGRAM
%token ZERO
%token ZEROS
%token ZEROES
%token SPACE
%token SPACES

%token DOT
%token PLUS
%token MINUS
%token EQUAL
%token LESS
%token MULTIPLY_OP
%token DIVIDE_OP
%token POWER
%token GREATERTHAN
%token EQUALORLESS
%token EQUALORGREATER
%token LPARENTHESIS
%token RPARENTHESIS
%token COMMA

%token <sval> IDENTIFIER
%token <sval> NUMERIC
%token <sval> ALPHANUMERIC

%token <sval> PIC_STRING
%token <sval> PARAGRAPH_NAME
%token REMAINDER
%token ON
%token SIZE
%token ERROR
%token FUNCTION
%token OCCURS
%token INDEXED
%token SET
%token SEARCH
%token AT
%token WHEN
%token END_SEARCH

%token INSPECT
%token TALLYING
%token CHARACTERS
%token ALL
%token BEFORE
%token AFTER
%token INITIAL
%token LEADING
%token REPLACING
%token FIRST
%token CONVERTING

%token OPEN
%token INPUT
%token OUTPUT
%token EXTEND
%token IO
%token CLOSE
%token WRITE
%token READ
%token REWRITE
%token ORGANIZATION
%token ACCESS
%token MODE
%token DYNAMIC
%token RECORD
%token KEY
%token ALTERNATE
%token STATUS
%token IS
%token BLOCK
%token CONTAINS
%token RECORDS

%token START
%token INVALID
%token NOT
%token WITH
%token NO
%token ADVANCING
%token EVALUATE
%token OTHER
%token END_EVALUATE

%type <sval> value
%type <sval> data_level
%type <sval> picture
%type <sval> initial_value
%type <sval> identifier_list
%type <sval> identifier_reference
%type <sval> value_list
%type <sval> expression
%type <sval> display_argument
%type <sval> display_arguments
%type <sval> subscript
%type <ival> read_modifiers

%precedence IF_WITHOUT_ELSE
%precedence ELSE


%start prog

/* Libera valores descartados pelo parser */
%destructor { free($$); } <sval>

%%

prog:
    divisions end_program
    ;

end_program:
    END PROGRAM IDENTIFIER DOT
    {
        printf("Fim do programa: %s\n", $3);
        free($3);
    }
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

/* Identification Division */

identification_division:
    IDENTIFICATION DIVISION DOT
    PROGRAM_ID DOT IDENTIFIER DOT
    {
        printf("Program ID: %s\n", $6);
        free($6);
    }
    ;

/* Environment Division */

environment_division:
    ENVIRONMENT DIVISION DOT
    environment_sections
    ;

environment_sections:
    configuration_section
    | input_output_section
    | configuration_section input_output_section
    | input_output_section configuration_section
    | environment_sections file_control_section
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
        printf("SELECT encontrado: %s\n", $2);
        free($2);
    }
;

assign_target:
    IDENTIFIER
    {
        free($1);
    }
  | ALPHANUMERIC
    {
        free($1);
    }
;

select_options:
    %empty
  | select_options ORGANIZATION INDEXED
  | select_options ORGANIZATION IS INDEXED
  | select_options ACCESS MODE DYNAMIC
  | select_options ACCESS MODE IS DYNAMIC
  | select_options RECORD KEY IDENTIFIER
    {
        free($4);
    }
  | select_options RECORD KEY IS IDENTIFIER
    {
        free($5);
    }
  | select_options ALTERNATE RECORD KEY IDENTIFIER
    {
        free($5);
    }
  | select_options ALTERNATE RECORD KEY IS IDENTIFIER
    {
        free($6);
    }
  | select_options FILE_TOKEN STATUS IDENTIFIER
    {
        free($4);
    }
  | select_options FILE_TOKEN STATUS IS IDENTIFIER
    {
        free($5);
    }
;

fd_clauses:
    %empty
  | fd_clauses BLOCK CONTAINS NUMERIC RECORDS
    {
        free($4);
    }
  | fd_clauses RECORD CONTAINS NUMERIC CHARACTERS
    {
        free($4);
    }
;

open_statement:
    OPEN OUTPUT IDENTIFIER optional_dot
    {
        printf("OPEN OUTPUT encontrado: %s\n", $3);
        free($3);
    }
  | OPEN INPUT IDENTIFIER optional_dot
    {
        printf("OPEN INPUT encontrado: %s\n", $3);
        free($3);
    }
  | OPEN EXTEND IDENTIFIER optional_dot
    {
        printf("OPEN EXTEND encontrado: %s\n", $3);
        free($3);
    }
  | OPEN IO IDENTIFIER optional_dot
    {
        printf("OPEN IO encontrado: %s\n", $3);
        free($3);
    }
;

configuration_section:
    CONFIGURATION SECTION DOT
    ;

input_output_section:
    INPUT_OUTPUT SECTION DOT
    ;

/* Data Division */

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
        printf("FD encontrado: %s\n", $2);
        free($2);
    }
;

working_storage_section:
    WORKING_STORAGE SECTION DOT
    data_declarations
    ;

local_storage_section:
    LOCAL_STORAGE SECTION DOT
    data_declarations
    ;

linkage_section:
    LINKAGE SECTION DOT
    data_declarations
    ;


data_declarations:
    %empty
    | data_declarations data_declaration
    ;

table_clause:
    %empty
  | OCCURS NUMERIC TIMES
    {
        free($2);
    }
  | OCCURS NUMERIC TIMES INDEXED BY IDENTIFIER
    {
        free($2);
        free($6);
    }
;
data_declaration:
    data_level IDENTIFIER table_clause DOT
    {
        printf("Grupo de dados: nivel %s, nome %s\n", $1, $2);

        free($1);
        free($2);
    }
  | data_level IDENTIFIER picture initial_value table_clause DOT
    {
        printf("Variavel: nivel %s, nome %s\n", $1, $2);
        printf("Picture: %s\n", $3);

        free($1);
        free($2);
        free($3);
        free($4);
    }
  | data_level IDENTIFIER picture table_clause DOT
    {
        printf("Variavel: nivel %s, nome %s\n", $1, $2);
        printf("Picture: %s\n", $3);

        free($1);
        free($2);
        free($3);
    }
;

data_level:
    NUMERIC
    {
        $$ = $1;
    }
    ;

picture:
    PIC PIC_STRING
    {
        $$ = $2;
    }
    | PICTURE PIC_STRING
    {
        $$ = $2;
    }
    ;

initial_value:
    VALUE value
    {
        $$ = $2;
    }
    | VALUES value
    {
        $$ = $2;
    }
    ;


expression:
    value
    {
        $$ = $1;
    }
  | expression PLUS expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }
        sprintf($$, "%s + %s", $1, $3);
        free($1);
        free($3);
    }
  | expression MINUS expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }
        sprintf($$, "%s - %s", $1, $3);
        free($1);
        free($3);
    }
  | expression MULTIPLY_OP expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }
        sprintf($$, "%s * %s", $1, $3);
        free($1);
        free($3);
    }
  | expression DIVIDE_OP expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 4);
        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }
        sprintf($$, "%s / %s", $1, $3);
        free($1);
        free($3);
    }
  | expression POWER expression
    {
        $$ = malloc(strlen($1) + strlen($3) + 5);
        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }
        sprintf($$, "%s ** %s", $1, $3);
        free($1);
        free($3);
    }
;

/* Procedure Division */

procedure_division:
    PROCEDURE DIVISION DOT
    procedure_body
    ;

procedure_body:
    %empty
    | procedure_body paragraph
    | procedure_body statement
    ;

paragraph:
    PARAGRAPH_NAME DOT
    {
        printf("Paragrafo: %s\n", $1);
        free($1);
    }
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
;

read_statement:
    READ IDENTIFIER read_modifiers optional_dot
    {
        if ($3)
            printf("READ INTO encontrado: %s\n", $2);
        else
            printf("READ encontrado: %s\n", $2);
        free($2);
    }
  | READ IDENTIFIER read_modifiers invalid_key_clauses
    {
        printf("READ com INVALID KEY encontrado: %s\n", $2);
        free($2);
    }
;

/* [INTO x] [RECORD] [KEY [IS] x], em qualquer ordem */
read_modifiers:
    %empty
    {
        $$ = 0;
    }
  | read_modifiers INTO IDENTIFIER
    {
        free($3);
        $$ = 1;
    }
  | read_modifiers RECORD
    {
        $$ = $1;
    }
  | read_modifiers KEY IDENTIFIER
    {
        free($3);
        $$ = $1;
    }
  | read_modifiers KEY IS IDENTIFIER
    {
        free($4);
        $$ = $1;
    }
;

write_statement:
    WRITE IDENTIFIER optional_dot
    {
        printf("WRITE encontrado: %s\n", $2);
        free($2);
    }
  | WRITE IDENTIFIER FROM value optional_dot
    {
        printf("WRITE FROM encontrado: %s\n", $2);
        free($2);
        free($4);
    }
  | WRITE IDENTIFIER invalid_key_clauses
    {
        printf("WRITE com INVALID KEY encontrado: %s\n", $2);
        free($2);
    }
  | WRITE IDENTIFIER FROM value invalid_key_clauses
    {
        printf("WRITE FROM com INVALID KEY encontrado: %s\n", $2);
        free($2);
        free($4);
    }
;

/* Clausulas condicionais de arquivo (READ / WRITE / START).
   Sem END-xxx, o statement_list termina no proximo token que nao inicia
   comando (NOT, ELSE, WHEN, nome de paragrafo, ...). Nao tem optional_dot
   no fim: o ponto e consumido pelo ultimo comando da lista. */
invalid_key_clauses:
    INVALID KEY statement_list
  | NOT INVALID KEY statement_list
  | INVALID KEY statement_list NOT INVALID KEY statement_list
;

start_statement:
    START IDENTIFIER start_key optional_dot
    {
        printf("START encontrado: %s\n", $2);
        free($2);
    }
  | START IDENTIFIER start_key invalid_key_clauses
    {
        printf("START com INVALID KEY encontrado: %s\n", $2);
        free($2);
    }
;

start_key:
    KEY start_is start_relation start_to value
    {
        free($5);
    }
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
        printf("EVALUATE encontrado.\n");
        free($2);
    }
;

when_clauses:
    when_clause
  | when_clauses when_clause
;

when_clause:
    WHEN value statement_list
    {
        free($2);
    }
  | WHEN OTHER statement_list
;

close_statement:
    CLOSE IDENTIFIER optional_dot
    {
        printf("CLOSE encontrado: %s\n", $2);
        free($2);
    }
;

inspect_statement:
    INSPECT IDENTIFIER TALLYING IDENTIFIER tallying_clauses optional_dot
    {
        printf("INSPECT TALLYING encontrado.\n");
        free($2);
        free($4);
    }
  | INSPECT IDENTIFIER REPLACING replacing_clauses optional_dot
    {
        printf("INSPECT REPLACING encontrado.\n");
        free($2);
    }
  | INSPECT IDENTIFIER CONVERTING value TO value optional_dot
    {
        printf("INSPECT CONVERTING encontrado.\n");
        free($2);
        free($4);
        free($6);
    }
;

replacing_clauses:
    replacing_clause
  | replacing_clauses replacing_clause
;

replacing_clause:
    FIRST value BY value
    {
        free($2);
        free($4);
    }
  | ALL value BY value
    {
        free($2);
        free($4);
    }
  | CHARACTERS BY value
    {
        free($3);
    }
  | ALL value BY value AFTER INITIAL value BEFORE INITIAL value
    {
        free($2);
        free($4);
        free($7);
        free($10);
    }
  | ALL value BY value AFTER INITIAL value
    {
        free($2);
        free($4);
        free($7);
    }
  | ALL value BY value BEFORE INITIAL value
    {
        free($2);
        free($4);
        free($7);
    }
;

tallying_clauses:
    tallying_clause
  | tallying_clauses tallying_clause
;

tallying_clause:
    FOR CHARACTERS
  | FOR ALL value
    {
        free($3);
    }
  | FOR CHARACTERS BEFORE INITIAL value
    {
        free($5);
    }
  | FOR CHARACTERS AFTER INITIAL value
    {
        free($5);
    }
  | FOR LEADING value
    {
        free($3);
    }
;

compute_statement:
    COMPUTE IDENTIFIER EQUAL expression optional_dot
    {
        printf("COMPUTE encontrado: %s\n", $2);
        free($2);
        free($4);
    }
;

set_statement:
    SET IDENTIFIER TO value optional_dot
    {
        printf("SET encontrado.\n");
        free($2);
        free($4);
    }
;

if_statement:
    /* IF com encerramento implícito, sem ELSE */
    IF condition statement_list %prec IF_WITHOUT_ELSE
    {
        printf("IF encontrado.\n");
    }

  | IF condition statement_list ELSE statement_list
    {
        printf("IF ELSE encontrado.\n");
    }

  | IF condition statement_list END_IF optional_dot
    {
        printf("IF END-IF encontrado.\n");
    }

  | IF condition statement_list ELSE statement_list END_IF optional_dot
    {
        printf("IF ELSE END-IF encontrado.\n");
    }
;


statement_list:
    %empty
  | statement_list statement
;

display_statement:
    DISPLAY display_arguments optional_dot
    {
        printf("Comando DISPLAY encontrado.\n");
        free($2);
    }
  | DISPLAY display_arguments WITH NO ADVANCING optional_dot
    {
        printf("Comando DISPLAY WITH NO ADVANCING encontrado.\n");
        free($2);
    }
;

perform_statement:
    PERFORM PARAGRAPH_NAME optional_dot
    {
        printf("PERFORM encontrado: %s\n", $2);
        free($2);
    }
  | PERFORM PARAGRAPH_NAME UNTIL condition optional_dot
    {
        printf("PERFORM UNTIL encontrado: %s\n", $2);
        free($2);
    }
;

condition:
    value EQUAL value
    {
        free($1);
        free($3);
    }
  | value GREATERTHAN value
    {
        free($1);
        free($3);
    }
  | value EQUALORLESS value
    {
        free($1);
        free($3);
    }
  | value EQUALORGREATER value
    {
        free($1);
        free($3);
    }
  | condition OR value
    {
        free($3);
    }
;

optional_dot:
    DOT
  | %empty
;

display_arguments:
    display_argument
    {
        $$ = $1;
    }
  | display_arguments display_argument
    {
        $$ = $1;
        free($2);
    }
;

display_argument:
    value
;

on_size_error:
    ON SIZE ERROR DISPLAY display_arguments
    {
        free($5);
    }
;

move_statement:
    MOVE value TO identifier_list optional_dot
    {
        printf("MOVE encontrado.\n");
        free($2);
        free($4);
    }
;

identifier_list:
    identifier_reference
    {
        $$ = $1;
    }
  | identifier_list identifier_reference
    {
        char *temp = realloc($1, strlen($1) + strlen($2) + 2);

        if (temp == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }

        strcat(temp, " ");
        strcat(temp, $2);

        $$ = temp;
        free($2);
    }
  | identifier_list COMMA identifier_reference
    {
        char *temp = realloc($1, strlen($1) + strlen($3) + 2);

        if (temp == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }

        strcat(temp, " ");
        strcat(temp, $3);

        $$ = temp;
        free($3);
    }
;

accept_statement:
    ACCEPT IDENTIFIER DOT
    {
        printf("Comando ACCEPT encontrado.\n");
        free($2);
    }
    ;

search_statement:
    SEARCH IDENTIFIER
    search_clauses
    END_SEARCH optional_dot
    {
        printf("SEARCH encontrado.\n");
        free($2);
    }
;

search_clauses:
    AT END display_statement
    WHEN condition statement_list
;

value:
    NUMERIC
    {
        $$ = $1;
    }
  | ALPHANUMERIC
    {
        $$ = $1;
    }
  | identifier_reference
    {
        $$ = $1;
    }
  | ZERO
    {
        $$ = strdup("ZERO");
    }
  | ZEROS
    {
        $$ = strdup("ZEROS");
    }
  | ZEROES
    {
        $$ = strdup("ZEROES");
    }
  | SPACE
    {
        $$ = strdup("SPACE");
    }
  | SPACES
    {
        $$ = strdup("SPACES");
    }
  | FUNCTION IDENTIFIER LPARENTHESIS IDENTIFIER RPARENTHESIS
    {
        $$ = malloc(strlen($2) + strlen($4) + 11);

        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }

        sprintf($$, "FUNCTION %s(%s)", $2, $4);

        free($2);
        free($4);
    }
;

value_list:
    value
    {
        $$ = strdup($1);
        free($1);
    }
  | value_list value
    {
        char *temp = realloc($1, strlen($1) + strlen($2) + 2);

        if (temp == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }

        strcat(temp, " ");
        strcat(temp, $2);

        $$ = temp;
        free($2);
    }
;

arithmetic_statement:

    /* ADD: valores TO identificadores */
    ADD value_list TO identifier_list optional_dot
    {
        printf("Comando ADD encontrado.\n");
        free($2);
        free($4);
    }

    /* ADD: valores TO identificadores GIVING */
  | ADD value_list TO identifier_list GIVING identifier_list optional_dot
    {
        printf("Comando ADD com GIVING encontrado.\n");
        free($2);
        free($4);
        free($6);
    }

    /* ADD: valores GIVING identificadores */
  | ADD value_list GIVING identifier_list optional_dot
    {
        printf("Comando ADD com GIVING encontrado.\n");
        free($2);
        free($4);
    }

    /* ADD: ON SIZE ERROR */
  | ADD value_list TO identifier_list on_size_error optional_dot
    {
        printf("Comando ADD com ON SIZE ERROR encontrado.\n");
        free($2);
        free($4);
    }

    /* SUBTRACT: FROM */
  | SUBTRACT value_list FROM identifier_list optional_dot
    {
        printf("Comando SUBTRACT encontrado.\n");
        free($2);
        free($4);
    }

    /* SUBTRACT: FROM GIVING */
  | SUBTRACT value_list FROM identifier_list GIVING identifier_list optional_dot
    {
        printf("Comando SUBTRACT com GIVING encontrado.\n");
        free($2);
        free($4);
        free($6);
    }

    /* MULTIPLY: BY */
  | MULTIPLY value BY identifier_list optional_dot
    {
        printf("Comando MULTIPLY encontrado.\n");
        free($2);
        free($4);
    }

    /* MULTIPLY: BY GIVING */
  | MULTIPLY value BY identifier_list GIVING identifier_list optional_dot
    {
        printf("Comando MULTIPLY com GIVING encontrado.\n");
        free($2);
        free($4);
        free($6);
    }

    /* DIVIDE: BY GIVING REMAINDER */
  | DIVIDE value BY value GIVING identifier_list REMAINDER identifier_list optional_dot
    {
        printf("Comando DIVIDE com GIVING e REMAINDER encontrado.\n");
        free($2);
        free($4);
        free($6);
        free($8);
    }

    /* DIVIDE: INTO GIVING */
  | DIVIDE value INTO identifier_reference GIVING identifier_list optional_dot
    {
        printf("Comando DIVIDE com GIVING encontrado.\n");
        free($2);
        free($4);
        free($6);
    }
;

subscript:
    IDENTIFIER
    {
        $$ = $1;
    }
  | NUMERIC
    {
        $$ = $1;
    }
;

identifier_reference:
    IDENTIFIER
    {
        $$ = $1;
    }
  | IDENTIFIER OF IDENTIFIER
    {
        $$ = malloc(strlen($1) + strlen($3) + 5);

        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }

        sprintf($$, "%s OF %s", $1, $3);

        free($1);
        free($3);
    }
  | IDENTIFIER LPARENTHESIS subscript RPARENTHESIS
    {
        $$ = malloc(strlen($1) + strlen($3) + 3);

        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }

        sprintf($$, "%s(%s)", $1, $3);

        free($1);
        free($3);
    }
  | IDENTIFIER LPARENTHESIS subscript COMMA subscript RPARENTHESIS
    {
        $$ = malloc(strlen($1) + strlen($3) + strlen($5) + 4);

        if ($$ == NULL) {
            perror("Erro de memoria");
            exit(EXIT_FAILURE);
        }

        sprintf($$, "%s(%s,%s)", $1, $3, $5);

        free($1);
        free($3);
        free($5);
    }
;

stop_statement:
    STOP RUN DOT
    {
        printf("STOP RUN encontrado.\n");
    }
    | GOBACK DOT
    {
        printf("GOBACK encontrado.\n");
    }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro sintatico: %s\n", s);
}

int main(int argc, char *argv[]) {

    if (argc != 2) {
        fprintf(stderr, "Uso: %s <arquivo.cbl>\n", argv[0]);
        return EXIT_FAILURE;
    }

    readCharByChar(argv[1]);

    yydebug = 1;

    int result = yyparse();

    freeTokens();

    if (result == 0) {
        printf("Analise sintatica concluida com sucesso!\n");
        return EXIT_SUCCESS;
    }

    fprintf(stderr, "Falha na analise sintatica.\n");
    return EXIT_FAILURE;
}
