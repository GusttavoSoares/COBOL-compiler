
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../lexer/lexer.h"

int yylex(void);
void yyerror(const char *s);
%}

/* Valores semanticos */
%union {
    int ival;
    float fval;
    char *sval;
}

/* Divisoes */
%token IDENTIFICATION
%token ENVIRONMENT
%token DATA
%token PROCEDURE
%token DIVISION
%token SECTION

/* Identification Division */
%token PROGRAM_ID

/* Environment Division */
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

/* Data Division */
%token PIC
%token PICTURE
%token VALUE
%token VALUES

/* Procedure Division */
%token DISPLAY
%token ACCEPT
%token MOVE
%token TO
%token PERFORM
%token VARYING
%token FROM
%token BY
%token UNTIL
%token TIMES
%token END_PERFORM
%token IF
%token THEN
%token ELSE
%token END_IF

/* Operacoes */
%token ADD
%token SUBTRACT
%token MULTIPLY
%token DIVIDE
%token COMPUTE
%token GIVING
%token INTO

/* Finalizacao */
%token STOP
%token RUN
%token GOBACK
%token END

/* Valores especiais */
%token PROGRAM
%token ZERO
%token ZEROS
%token ZEROES
%token SPACE
%token SPACES

/* Operadores e pontuacao */
%token DOT
%token PLUS
%token MINUS
%token EQUAL
%token LESS
%token GREATERTHAN
%token EQUALORLESS
%token EQUALORGREATER
%token LPARENTHESIS
%token RPARENTHESIS

/* Tokens com valores semanticos */
%token <sval> IDENTIFIER
%token <sval> NUMERIC
%token <sval> ALPHANUMERIC

%type <sval> value

%start prog

/* Libera valores descartados pelo parser */
%destructor { free($$); } <sval>

%%

/* Estrutura principal */

prog:
    divisions
    ;

/* Divisoes do programa */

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
    FILE_TOKEN SECTION DOT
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

data_declaration:
    IDENTIFIER PIC IDENTIFIER DOT
    {
        printf("Declaracao de variavel: %s\n", $1);
        free($1);
        free($3);
    }
    | IDENTIFIER PICTURE IDENTIFIER DOT
    {
        printf("Declaracao de variavel: %s\n", $1);
        free($1);
        free($3);
    }
    ;

/* Procedure Division */

procedure_division:
    PROCEDURE DIVISION DOT
    statements
    ;

statements:
    %empty
    | statements statement
    ;

statement:
    display_statement
    | move_statement
    | accept_statement
    | arithmetic_statement
    | stop_statement
    ;

display_statement:
    DISPLAY ALPHANUMERIC DOT
    {
        printf("Comando DISPLAY encontrado.\n");
        free($2);
    }
    | DISPLAY IDENTIFIER DOT
    {
        printf("DISPLAY da variavel: %s\n", $2);
        free($2);
    }
    ;

move_statement:
    MOVE value TO IDENTIFIER DOT
    {
        printf("Comando MOVE encontrado.\n");
        free($2);
        free($4);
    }
    ;

accept_statement:
    ACCEPT IDENTIFIER DOT
    {
        printf("Comando ACCEPT encontrado.\n");
        free($2);
    }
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
    | IDENTIFIER
    {
        $$ = $1;
    }
    ;

arithmetic_statement:
    ADD NUMERIC TO IDENTIFIER DOT
    {
        printf("Comando ADD encontrado.\n");
        free($2);
        free($4);
    }
    | SUBTRACT NUMERIC FROM IDENTIFIER DOT
    {
        printf("Comando SUBTRACT encontrado.\n");
        free($2);
        free($4);
    }
    | MULTIPLY NUMERIC BY IDENTIFIER DOT
    {
        printf("Comando MULTIPLY encontrado.\n");
        free($2);
        free($4);
    }
    | DIVIDE NUMERIC INTO IDENTIFIER DOT
    {
        printf("Comando DIVIDE encontrado.\n");
        free($2);
        free($4);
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

    int result = yyparse();

    freeTokens();

    if (result == 0) {
        printf("Analise sintatica concluida com sucesso!\n");
        return EXIT_SUCCESS;
    }

    fprintf(stderr, "Falha na analise sintatica.\n");
    return EXIT_FAILURE;
}
