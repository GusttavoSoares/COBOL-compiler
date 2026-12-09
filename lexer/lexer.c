#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <ctype.h>
#include <stdbool.h>
#include "lexer.h"
#include "parser/parser.tab.h"

size_t currentToken = 0;

int yylex(void) {

    if (currentToken >= tokens.length) {
        return 0;
    }

    struct Token t = tokens.items[currentToken++];

    fprintf(stderr, "LEXER: categoria=%s, lexema=%s\n",
        t.tokencategory, t.lexeme);

    static bool inProcedureDivision = false;

    if (strcmp(t.tokencategory, "IDENTIFICATION") == 0)
        return IDENTIFICATION;
    else if (strcmp(t.tokencategory, "ENVIRONMENT") == 0)
        return ENVIRONMENT;
    else if (strcmp(t.tokencategory, "DATA") == 0)
        return DATA;
    else if (strcmp(t.tokencategory, "PROCEDURE") == 0) {
        if (currentToken < tokens.length &&
            strcmp(tokens.items[currentToken].tokencategory, "DIVISION") == 0) {
            inProcedureDivision = true;
        }
        return PROCEDURE;
    }
    else if (strcmp(t.tokencategory, "DIVISION") == 0)
        return DIVISION;
    else if (strcmp(t.tokencategory, "SECTION") == 0)
        return SECTION;
    else if (strcmp(t.tokencategory, "PROGRAM-ID") == 0)
        return PROGRAM_ID;
    else if (strcmp(t.tokencategory, "CONFIGURATION") == 0)
        return CONFIGURATION;
    else if (strcmp(t.tokencategory, "INPUT-OUTPUT") == 0)
        return INPUT_OUTPUT;
    else if (strcmp(t.tokencategory, "FILE") == 0)
        return FILE_TOKEN;
    else if (strcmp(t.tokencategory, "WORKING-STORAGE") == 0)
        return WORKING_STORAGE;
    else if (strcmp(t.tokencategory, "LOCAL-STORAGE") == 0)
        return LOCAL_STORAGE;
    else if (strcmp(t.tokencategory, "LINKAGE") == 0)
        return LINKAGE;
    else if (strcmp(t.tokencategory, "SCREEN") == 0)
        return SCREEN;
    else if (strcmp(t.tokencategory, "SOURCE-COMPUTER") == 0)
        return SOURCE_COMPUTER;
    else if (strcmp(t.tokencategory, "OBJECT-COMPUTER") == 0)
        return OBJECT_COMPUTER;
    else if (strcmp(t.tokencategory, "SPECIAL-NAMES") == 0)
        return SPECIAL_NAMES;
    else if (strcmp(t.tokencategory, "DECIMAL-POINT") == 0)
        return DECIMAL_POINT;
    else if (strcmp(t.tokencategory, "FILE-CONTROL") == 0)
        return FILE_CONTROL;
    else if (strcmp(t.tokencategory, "I-O-CONTROL") == 0)
        return IO_CONTROL;
    else if (strcmp(t.tokencategory, "SELECT") == 0)
        return SELECT;
    else if (strcmp(t.tokencategory, "ASSIGN") == 0)
        return ASSIGN;
    else if (strcmp(t.tokencategory, "LINE") == 0)
        return LINE;
    else if (strcmp(t.tokencategory, "SEQUENTIAL") == 0)
        return SEQUENTIAL;
    else if (strcmp(t.tokencategory, "PIC") == 0)
        return PIC;
    else if (strcmp(t.tokencategory, "PICTURE") == 0)
        return PICTURE;
    else if (strcmp(t.tokencategory, "COMP") == 0)
        return COMP;
    else if (strcmp(t.tokencategory, "VALUE") == 0)
        return VALUE;
    else if (strcmp(t.tokencategory, "VALUES") == 0)
        return VALUES;
    else if (strcmp(t.tokencategory, "DISPLAY") == 0)
        return DISPLAY;
    else if (strcmp(t.tokencategory, "ACCEPT") == 0)
        return ACCEPT;
    else if (strcmp(t.tokencategory, "MOVE") == 0)
        return MOVE;
    else if (strcmp(t.tokencategory, "TO") == 0)
        return TO;
    else if (strcmp(t.tokencategory, "PERFORM") == 0)
        return PERFORM;
    else if (strcmp(t.tokencategory, "VARYING") == 0)
        return VARYING;
    else if (strcmp(t.tokencategory, "FROM") == 0)
        return FROM;
    else if (strcmp(t.tokencategory, "BY") == 0)
        return BY;
    else if (strcmp(t.tokencategory, "UNTIL") == 0)
        return UNTIL;
    else if (strcmp(t.tokencategory, "TIMES") == 0)
        return TIMES;
    else if (strcmp(t.tokencategory, "END-PERFORM") == 0)
        return END_PERFORM;
    else if (strcmp(t.tokencategory, "IF") == 0)
        return IF;
    else if (strcmp(t.tokencategory, "THEN") == 0)
        return THEN;
    else if (strcmp(t.tokencategory, "ELSE") == 0)
        return ELSE;
    else if (strcmp(t.tokencategory, "END-IF") == 0)
        return END_IF;
    else if (strcmp(t.tokencategory, "ADD") == 0)
        return ADD;
    else if (strcmp(t.tokencategory, "SUBTRACT") == 0)
        return SUBTRACT;
    else if (strcmp(t.tokencategory, "MULTIPLY") == 0)
        return MULTIPLY;
    else if (strcmp(t.tokencategory, "DIVIDE") == 0)
        return DIVIDE;
    else if (strcmp(t.tokencategory, "COMPUTE") == 0)
        return COMPUTE;
    else if (strcmp(t.tokencategory, "GIVING") == 0)
        return GIVING;
    else if (strcmp(t.tokencategory, "STOP") == 0)
        return STOP;
    else if (strcmp(t.tokencategory, "RUN") == 0)
        return RUN;
    else if (strcmp(t.tokencategory, "GOBACK") == 0)
        return GOBACK;
    else if (strcmp(t.tokencategory, "EXIT") == 0)
        return EXIT_TOKEN;
    else if (strcmp(t.tokencategory, "CONTINUE") == 0)
        return CONTINUE;
    else if (strcmp(t.tokencategory, "GO") == 0)
        return GO;
    else if (strcmp(t.tokencategory, "INITIALIZE") == 0)
        return INITIALIZE;
    else if (strcmp(t.tokencategory, "ALPHANUMERIC_KW") == 0)
        return ALPHANUMERIC_KW;
    else if (strcmp(t.tokencategory, "NUMERIC_KW") == 0)
        return NUMERIC_KW;
    else if (strcmp(t.tokencategory, "CALL") == 0)
        return CALL;
    else if (strcmp(t.tokencategory, "USING") == 0)
        return USING;
    else if (strcmp(t.tokencategory, "COPY") == 0)
        return COPY;
    else if (strcmp(t.tokencategory, "LENGTH") == 0)
        return LENGTH;
    else if (strcmp(t.tokencategory, "END") == 0)
        return END;
    else if (strcmp(t.tokencategory, "END-READ") == 0)
        return END_READ;
    else if (strcmp(t.tokencategory, "PROGRAM") == 0)
        return PROGRAM;
    else if (strcmp(t.tokencategory, "ZERO") == 0)
        return ZERO;
    else if (strcmp(t.tokencategory, "ZEROS") == 0)
        return ZEROS;
    else if (strcmp(t.tokencategory, "ZEROES") == 0)
        return ZEROES;
    else if (strcmp(t.tokencategory, "SPACE") == 0)
        return SPACE;
    else if (strcmp(t.tokencategory, "SPACES") == 0)
        return SPACES;
    else if (strcmp(t.tokencategory, "DOT") == 0)
        return DOT;
    else if (strcmp(t.tokencategory, "COLON") == 0)
        return COLON;
    else if (strcmp(t.tokencategory, "PLUS") == 0)
        return PLUS;
    else if (strcmp(t.tokencategory, "MINUS") == 0)
        return MINUS;
    else if (strcmp(t.tokencategory, "EQUAL") == 0)
        return EQUAL;
    else if (strcmp(t.tokencategory, "LESS") == 0)
        return LESS;
    else if (strcmp(t.tokencategory, "GREATER") == 0)
        return GREATER;
    else if (strcmp(t.tokencategory, "THAN") == 0)
        return THAN;
    else if (strcmp(t.tokencategory, "GREATERTHAN") == 0)
        return GREATERTHAN;
    else if (strcmp(t.tokencategory, "EQUALORLESS") == 0)
        return EQUALORLESS;
    else if (strcmp(t.tokencategory, "EQUALORGREATER") == 0)
        return EQUALORGREATER;
    else if (strcmp(t.tokencategory, "LPARENTHESIS") == 0)
        return LPARENTHESIS;
    else if (strcmp(t.tokencategory, "RPARENTHESIS") == 0)
        return RPARENTHESIS;
    else if (strcmp(t.tokencategory, "INTO") == 0)
        return INTO;
    else if (strcmp(t.tokencategory, "REMAINDER") == 0)
        return REMAINDER;
    else if (strcmp(t.tokencategory, "ON") == 0)
        return ON;
    else if (strcmp(t.tokencategory, "SIZE") == 0)
        return SIZE;
    else if (strcmp(t.tokencategory, "FUNCTION") == 0)
        return FUNCTION;
    else if (strcmp(t.tokencategory, "OR") == 0)
        return OR;
    else if (strcmp(t.tokencategory, "AND") == 0)
        return AND;
    else if (strcmp(t.tokencategory, "MULTIPLY_OP") == 0)
        return MULTIPLY_OP;
    else if (strcmp(t.tokencategory, "DIVIDE_OP") == 0)
        return DIVIDE_OP;
    else if (strcmp(t.tokencategory, "POWER") == 0)
        return POWER;
    else if (strcasecmp(t.lexeme, "OCCURS") == 0)
        return OCCURS;
    else if (strcasecmp(t.lexeme, "INDEXED") == 0)
        return INDEXED;
    else if (strcmp(t.tokencategory, "COMMA") == 0)
        return COMMA;
    else if (strcasecmp(t.lexeme, "SET") == 0)
        return SET;
    else if (strcmp(t.tokencategory, "SEARCH") == 0)
        return SEARCH;
    else if (strcmp(t.tokencategory, "AT") == 0)
        return AT;
    else if (strcmp(t.tokencategory, "WHEN") == 0)
        return WHEN;
    else if (strcmp(t.tokencategory, "END-SEARCH") == 0)
        return END_SEARCH;
    else if (strcmp(t.tokencategory, "INSPECT") == 0)
        return INSPECT;
    else if (strcmp(t.tokencategory, "TALLYING") == 0)
        return TALLYING;
    else if (strcmp(t.tokencategory, "CHARACTERS") == 0)
        return CHARACTERS;
    else if (strcmp(t.tokencategory, "ALL") == 0)
        return ALL;
    else if (strcmp(t.tokencategory, "BEFORE") == 0)
        return BEFORE;
    else if (strcmp(t.tokencategory, "AFTER") == 0)
        return AFTER;
    else if (strcmp(t.tokencategory, "INITIAL") == 0)
        return INITIAL;
    else if (strcmp(t.tokencategory, "LEADING") == 0)
        return LEADING;
    else if (strcmp(t.tokencategory, "REPLACING") == 0)
        return REPLACING;
    else if (strcmp(t.tokencategory, "FIRST") == 0)
        return FIRST;
    else if (strcmp(t.tokencategory, "CONVERTING") == 0)
        return CONVERTING;
    else if (strcmp(t.tokencategory, "FOR") == 0)
        return FOR;
    else if (strcmp(t.tokencategory, "FD") == 0)
        return FD;
    else if (strcmp(t.tokencategory, "OPEN") == 0)
        return OPEN;
    else if (strcmp(t.tokencategory, "INPUT") == 0)
        return INPUT;
    else if (strcmp(t.tokencategory, "OUTPUT") == 0)
        return OUTPUT;
    else if (strcmp(t.tokencategory, "EXTEND") == 0)
        return EXTEND;
    else if (strcmp(t.tokencategory, "IO") == 0 ||
             strcmp(t.tokencategory, "I-O") == 0)
        return IO;
    else if (strcmp(t.tokencategory, "START") == 0)
        return START;
    else if (strcmp(t.tokencategory, "INVALID") == 0)
        return INVALID;
    else if (strcmp(t.tokencategory, "NOT") == 0)
        return NOT;
    else if (strcmp(t.tokencategory, "WITH") == 0)
        return WITH;
    else if (strcmp(t.tokencategory, "NO") == 0)
        return NO;
    else if (strcmp(t.tokencategory, "ADVANCING") == 0)
        return ADVANCING;
    else if (strcmp(t.tokencategory, "EVALUATE") == 0)
        return EVALUATE;
    else if (strcmp(t.tokencategory, "OTHER") == 0)
        return OTHER;
    else if (strcmp(t.tokencategory, "END-EVALUATE") == 0)
        return END_EVALUATE;
    else if (strcmp(t.tokencategory, "CLOSE") == 0)
        return CLOSE;
    else if (strcmp(t.tokencategory, "WRITE") == 0)
        return WRITE;
    else if (strcmp(t.tokencategory, "READ") == 0)
        return READ;
    else if (strcmp(t.tokencategory, "REWRITE") == 0)
        return REWRITE;
    else if (strcmp(t.tokencategory, "ORGANIZATION") == 0)
        return ORGANIZATION;
    else if (strcmp(t.tokencategory, "ACCESS") == 0)
        return ACCESS;
    else if (strcmp(t.tokencategory, "MODE") == 0)
        return MODE;
    else if (strcmp(t.tokencategory, "DYNAMIC") == 0)
        return DYNAMIC;
    else if (strcmp(t.tokencategory, "RECORD") == 0)
        return RECORD;
    else if (strcmp(t.tokencategory, "KEY") == 0)
        return KEY;
    else if (strcmp(t.tokencategory, "ALTERNATE") == 0)
        return ALTERNATE;
    else if (strcmp(t.tokencategory, "STATUS") == 0)
        return STATUS;
    else if (strcmp(t.tokencategory, "IS") == 0)
        return IS;
    else if (strcmp(t.tokencategory, "BLOCK") == 0)
        return BLOCK;
    else if (strcmp(t.tokencategory, "CONTAINS") == 0)
        return CONTAINS;
    else if (strcmp(t.tokencategory, "RECORDS") == 0)
        return RECORDS;
    else if (strcmp(t.tokencategory, "ERROR") == 0)
        return ERROR;
    else if (strcmp(t.tokencategory, "IDENTIFIER") == 0) {
        bool isParagraphName = false;

        if (inProcedureDivision &&
            t.column >= 8 &&
            t.column <= 11 &&
            currentToken < tokens.length &&
            (strcmp(tokens.items[currentToken].tokencategory, "DOT") == 0 ||
             strcmp(tokens.items[currentToken].tokencategory, "SECTION") == 0)) {
            isParagraphName = true;
        }

        if ((currentToken >= 2 &&
             strcmp(tokens.items[currentToken - 2].tokencategory, "PERFORM") == 0) ||
            (currentToken >= 3 &&
             strcmp(tokens.items[currentToken - 2].tokencategory, "TO") == 0 &&
             strcmp(tokens.items[currentToken - 3].tokencategory, "GO") == 0)) {
            isParagraphName = true;
        }

        yylval.sval = strdup(t.lexeme);
        if (yylval.sval == NULL) {
            fprintf(stderr, "Erro: memoria insuficiente.\n");
            exit(EXIT_FAILURE);
        }

        if (isParagraphName) {
            fprintf(stderr, "LEXER: nome de paragrafo=%s\n", t.lexeme);
            return PARAGRAPH_NAME;
        }

        return IDENTIFIER;
    }
    else if (strcmp(t.tokencategory, "NUMERIC") == 0) {
        yylval.sval = strdup(t.lexeme);
        if (yylval.sval == NULL) {
            fprintf(stderr, "Erro: memoria insuficiente.\n");
            exit(EXIT_FAILURE);
        }
        return NUMERIC;
    }
    else if (strcmp(t.tokencategory, "ALPHANUMERIC") == 0) {
        yylval.sval = strdup(t.lexeme);
        if (yylval.sval == NULL) {
            fprintf(stderr, "Erro: memoria insuficiente.\n");
            exit(EXIT_FAILURE);
        }
        return ALPHANUMERIC;
    }
    else if (strcmp(t.tokencategory, "OF") == 0) {
        return OF;
    }
    else if (strcmp(t.tokencategory, "TOK_ERROR") == 0) {
        fprintf(stderr,
                "Erro lexico na linha %d, coluna %d: %s\n",
                t.line, t.column, t.lexeme);
        return YYUNDEF;
    }
    else if (strcmp(t.tokencategory, "PIC_STRING") == 0) {
        yylval.sval = strdup(t.lexeme);
        if (yylval.sval == NULL) {
            fprintf(stderr, "Erro: memoria insuficiente.\n");
            exit(EXIT_FAILURE);
        }
        return PIC_STRING;
    }

    fprintf(stderr,
            "Token nao reconhecido pelo parser: %s\n",
            t.tokencategory);

    return YYUNDEF;
}

bool isInvalidCharInColumn7 (char character) {
    if (character != ' ' && character != 'd' && character != 'D' && character != '*' && character != '/' && character != '-') {
        printf("caracter invalido na coluna 7: %c\n", character);
        return true;
    }
    return false;
}

bool isUserDefinedWord(char* lexeme) {
    int length = strlen(lexeme);
    bool hasLetter = false;

    if (length == 0 || length > 30)
        return false;

    char first = lexeme[0];
    char last = lexeme[length - 1];

    if (first == '-' || last == '-' ||
        first == '_' || last == '_')
        return false;

    for (int i = 0; lexeme[i] != '\0'; i++) {
        if (isalpha((unsigned char)lexeme[i])) {
            hasLetter = true;
        } else if (!isdigit((unsigned char)lexeme[i]) &&
                   lexeme[i] != '-' &&
                   lexeme[i] != '_') {
            return false;
        }
    }

    return hasLetter;
}

bool isNumberWithSigned(char* lexeme) {
    if (lexeme[0] == '-' || lexeme[0] == '+' )
        return true;
    return false;
}

bool isNumber(char* lexeme) {
    int start = 0;
    bool hasDecimalPoint = false;

    if (isNumberWithSigned(lexeme))
        start = 1;

    if (lexeme[start] == '\0')
        return false;

    for (int i = start; lexeme[i] != '\0'; i++) {
        char c = lexeme[i];

        if (isdigit((unsigned char)c))
            continue;

        if (c == '.') {
            if (hasDecimalPoint)
                return false;
            if (lexeme[i + 1] == '\0')
                return false;
            hasDecimalPoint = true;
            continue;
        }

        return false;
    }
    return true;
}

bool isAlphaNumeric(char* lexeme) {
    size_t len = strlen(lexeme);
    if (len < 2)
        return false;

    char first = lexeme[0];
    char last = lexeme[len - 1];

    return (first == '"' && last == '"') || (first == '\'' && last == '\'');
}

bool isLeftParenthesis (char * lexeme) {
    return strcmp(lexeme, "(") == 0;
}

bool isRightParenthesis (char * lexeme) {
    return strcmp(lexeme, ")") == 0;
}

bool isDot (char * lexeme) {
    return strcmp(lexeme, ".") == 0;
}

bool isMinus (char * lexeme) {
    return strcmp(lexeme, "-") == 0;
}

bool isEqual (char * lexeme) {
    return strcmp(lexeme, "=") == 0;
}

bool isLess (char * lexeme) {
    return strcmp(lexeme, "<" ) == 0;
}

bool isEqualOrLess (char * lexeme) {
    return strcmp(lexeme, "<=") == 0;
}

bool isEqualOrGreater (char * lexeme) {
    return strcmp(lexeme, ">=") == 0;
}

bool isGreater (char * lexeme) {
    return strcmp(lexeme, ">") == 0;
}

struct TokenList tokens = { NULL, 0, 0 };

void exit_nomem(void) {
    fprintf(stderr, "out of memory\n");
    exit(1);
}

static char* keywords[] = {
    "IDENTIFICATION", "ENVIRONMENT", "DATA", "PROCEDURE", "DIVISION", "SECTION",
    "PROGRAM-ID", "CONFIGURATION", "INPUT-OUTPUT", "FILE",
    "WORKING-STORAGE", "LOCAL-STORAGE", "LINKAGE", "SCREEN",
    "SOURCE-COMPUTER", "OBJECT-COMPUTER", "SPECIAL-NAMES", "DECIMAL-POINT",
    "FILE-CONTROL", "I-O-CONTROL", "LINE", "SEQUENTIAL",
    "SELECT", "ASSIGN", "END", "PROGRAM",

    "PIC", "PICTURE", "COMP", "VALUE", "VALUES",

    "ZERO", "ZEROS", "ZEROES", "SPACE", "SPACES",

    "DISPLAY", "ACCEPT", "MOVE", "TO", "PERFORM", "VARYING", "FROM", "BY",
    "UNTIL", "TIMES", "END-PERFORM", "IF", "THEN", "ELSE", "END-IF",
    "ADD", "SUBTRACT", "MULTIPLY", "DIVIDE", "COMPUTE", "GIVING",
    "STOP", "RUN", "GOBACK", "EXIT", "CONTINUE", "GO", "INITIALIZE",
    "CALL", "USING", "COPY", "LENGTH", "END-READ",
    "OF", "REMAINDER", "ON", "SIZE", "ERROR", "FUNCTION", "OR", "AND",
    "OCCURS", "INDEXED", "COMMA", "SET", "SEARCH", "AT", "WHEN", "END-SEARCH",
    "INSPECT", "TALLYING", "CHARACTERS", "ALL",
    "BEFORE", "AFTER", "INITIAL", "LEADING",
    "REPLACING", "FIRST", "CONVERTING", "FOR", "FD", 
    "OPEN", "INPUT", "OUTPUT", "EXTEND", "IO",
    "CLOSE", "WRITE", "READ", "REWRITE",
    "ORGANIZATION", "ACCESS", "MODE", "DYNAMIC",
    "RECORD", "KEY", "ALTERNATE", "STATUS", "IS", "BLOCK", "CONTAINS", "RECORDS", "INTO",
    "I-O", "START", "INVALID", "NOT", "WITH", "NO", "ADVANCING",
    "EVALUATE", "OTHER", "END-EVALUATE", "EQUAL", "LESS", "GREATER", "THAN",

    NULL
};

char* isKeyword(char* lexeme) {
    if (strcasecmp(lexeme, "ALPHANUMERIC") == 0) return "ALPHANUMERIC_KW";
    if (strcasecmp(lexeme, "NUMERIC") == 0) return "NUMERIC_KW";

    for (int i = 0; keywords[i] != NULL; i++) {
        if (strcasecmp(lexeme, keywords[i]) == 0) { 
            return keywords[i];
        }
    }
    return NULL;
}

void addToken(char* tokencategory, char* lexeme, int line, int column) { 
    if (tokens.length == tokens.capacity) {
        size_t new_capacity = tokens.capacity == 0 ? 16 : tokens.capacity * 2;
        struct Token* new_items = realloc(tokens.items, new_capacity * sizeof(struct Token));
        if (new_items == NULL) {
            exit_nomem();
        }
        tokens.items = new_items;
        tokens.capacity = new_capacity;
    }

    char* lexeme_copy = strdup(lexeme);
    if (lexeme_copy == NULL) {
        exit_nomem();
    }

    tokens.items[tokens.length].tokencategory = tokencategory;
    tokens.items[tokens.length].lexeme = lexeme_copy;
    tokens.items[tokens.length].line = line;
    tokens.items[tokens.length].column = column;
    tokens.length++;
}

void freeTokens(void) {
    for (size_t i = 0; i < tokens.length; i++) {
        free(tokens.items[i].lexeme);
    }
    free(tokens.items);
    tokens.items = NULL;
    tokens.length = 0;
    tokens.capacity = 0;
}

void defineTokenCategory(char* lexeme, int line, int column){
    char* keyword = isKeyword(lexeme);

    if (keyword != NULL) {
        addToken(keyword, lexeme, line, column);
    } else {
        bool isUserDefinedWord_bool = isUserDefinedWord(lexeme);

        if (isUserDefinedWord_bool) {
            addToken("IDENTIFIER", lexeme, line, column);
        } else if (isAlphaNumeric(lexeme)) {
            addToken("ALPHANUMERIC", lexeme, line, column);            
        } else if (isEqual(lexeme)) {
            addToken("EQUAL", lexeme, line, column);
        } else if (isLess(lexeme)) {
            addToken("LESS", lexeme, line, column);
        } else if (isEqualOrLess(lexeme)) {
            addToken("EQUALORLESS", lexeme, line, column);
        } else if (isEqualOrGreater(lexeme)) {
            addToken("EQUALORGREATER", lexeme, line, column);
        } else if (isGreater(lexeme)) {
            addToken("GREATERTHAN", lexeme, line, column);
        } else if (isLeftParenthesis(lexeme)) {
            addToken("LPARENTHESIS", lexeme, line, column);
        } else if (isRightParenthesis(lexeme)) {
            addToken("RPARENTHESIS", lexeme, line, column);
        } else if (isDot(lexeme)) {
            addToken("DOT", lexeme, line, column);
        } else if (strcmp(lexeme, ":") == 0) {
            addToken("COLON", lexeme, line, column);
        } else if (strcmp(lexeme, ",") == 0) {
            addToken("COMMA", lexeme, line, column);  
        } else if (strcmp(lexeme, "+") == 0) {
            addToken("PLUS", lexeme, line, column);
        } else if (strcmp(lexeme, "-") == 0) {
            addToken("MINUS", lexeme, line, column);
        } else if (strcmp(lexeme, "**") == 0) {
            addToken("POWER", lexeme, line, column);
        } else if (strcmp(lexeme, "*") == 0) {
            addToken("MULTIPLY_OP", lexeme, line, column);
        } else if (strcmp(lexeme, "/") == 0) {
            addToken("DIVIDE_OP", lexeme, line, column);
        } else if (isNumber(lexeme)) {
            if (isNumberWithSigned(lexeme)) {
                if (lexeme[0] == '-') {
                    addToken("MINUS", "-", line, column);
                } else {
                    addToken("PLUS", "+", line, column);
                }
                addToken("NUMERIC", lexeme + 1, line, column + 1);
            } else {
                addToken("NUMERIC", lexeme, line, column);
            }
        } else {
            printf("token invalido: %s (linha %d)\n", lexeme, line);
            addToken("TOK_ERROR", lexeme, line, column);
        }
    }
}

void appendToLexeme(char* s, size_t size, int character, int line, int column, int* startLine, int* startColumn) {
    size_t length = strlen(s);

    if (length == 0) {
        *startLine = line;
        *startColumn = column;
    }

    if (length < size - 1) {
        s[length] = (char) character;
        s[length + 1] = '\0';
    } else {
        printf("lexema muito longo na linha %d, coluna %d\n", *startLine, *startColumn);
    }
}

static char* commentEntryKeywords[] = {
    "AUTHOR", "INSTALLATION", "DATE-WRITTEN", "DATE-COMPILED", "SECURITY", "REMARKS",
    NULL
};

bool isCommentEntry(char* lexeme) {
    for (int i = 0; commentEntryKeywords[i] != NULL; i++) {
        if (strcasecmp(lexeme, commentEntryKeywords[i]) == 0)
            return true;
    }
    return false;
}

void readCharByChar(char * file) {
    FILE *filePointer = NULL;

    int columnCounterPosition = 0;
    int lineCounter = 1;
    char quoteChar = 0;
    bool isInPictureString = false;

    int startLine = 0;
    int startColumn = 0;
    
    int thisCharacter;
    char s[256];
    memset(s, 0, sizeof(s));
    filePointer = fopen(file, "r");
    
    if (filePointer == NULL) {
        perror("Error in file pointer ");
        return;
    }

    fseek(filePointer, 6, SEEK_CUR);
    columnCounterPosition = 6;
    
    while ((thisCharacter = fgetc(filePointer)) != EOF) {

        if (columnCounterPosition >= 72 && thisCharacter != '\n') {
            while ((thisCharacter = fgetc(filePointer)) != '\n' && thisCharacter != EOF) {}
            if (thisCharacter == EOF) {
                break;
            }
        }
        
        if (columnCounterPosition == 6 && thisCharacter != '\n') {
            if (isInvalidCharInColumn7(thisCharacter)) {
                char invalid[2] = { (char) thisCharacter, '\0' };
                addToken("TOK_ERROR", invalid, lineCounter, 7);
                columnCounterPosition++;
                continue;
            }
            if (thisCharacter == '*' || thisCharacter == '/' || thisCharacter == 'd' || thisCharacter == 'D') {
                while ((thisCharacter = fgetc(filePointer)) != '\n' && thisCharacter != EOF) {}
                if (thisCharacter == EOF) {
                    break;
                }
            }

            if (thisCharacter == '-') {
                thisCharacter = fgetc(filePointer);
                columnCounterPosition++;
                if (quoteChar != 0) {
                    while (thisCharacter == ' ' && columnCounterPosition < 72) {
                        thisCharacter = fgetc(filePointer);
                        columnCounterPosition++;
                    }
                    if (thisCharacter == quoteChar) {
                        columnCounterPosition++;
                        continue;
                    }
                }
            }
        }
        

        if (thisCharacter == '\n') {
            lineCounter++;
            columnCounterPosition = 6;

            for (int skipped = 0; skipped < 6; skipped++) {
                thisCharacter = fgetc(filePointer);
                if (thisCharacter == EOF)
                    break;
                if (thisCharacter == '\n') {
                    lineCounter++;
                    skipped = -1;
                }
            }
            continue;
        }

        int column = columnCounterPosition + 1;

        if (isInPictureString) {
            int nextCharacter = fgetc(filePointer);
            if (nextCharacter != EOF) {
                ungetc(nextCharacter, filePointer);
            }

            bool nextIsBlank = nextCharacter == ' ' || nextCharacter == '\n' || nextCharacter == '\r' || nextCharacter == EOF;
            bool endsPicture = thisCharacter == ' ' || thisCharacter == '\r' || ((thisCharacter == '.' || thisCharacter == ',') && nextIsBlank);

            if (!endsPicture) {
                appendToLexeme(s, sizeof(s), thisCharacter, lineCounter, column, &startLine, &startColumn);
                columnCounterPosition++;
                continue;
            }

            if (*s != 0 && strcasecmp(s, "IS") != 0) {
                addToken("PIC_STRING", s, startLine, startColumn);
                memset(s, 0, sizeof(s));
                isInPictureString = false;
            }
        }

        if (quoteChar == 0 && (thisCharacter == '"' || thisCharacter == '\'')) {
            if (*s != 0) {
                defineTokenCategory(s, startLine, startColumn);
                memset(s, 0, sizeof(s));
            }
            quoteChar = (char) thisCharacter;
            appendToLexeme(s, sizeof(s), thisCharacter, lineCounter, column, &startLine, &startColumn);
            columnCounterPosition++;
            continue;
        } else if (quoteChar != 0) {
            appendToLexeme(s, sizeof(s), thisCharacter, lineCounter, column, &startLine, &startColumn);
            if (thisCharacter == quoteChar) {
                quoteChar = 0;
                defineTokenCategory(s, startLine, startColumn);
                memset(s, 0, sizeof(s));
            }
            columnCounterPosition++;
            continue;
        }
        
        if (thisCharacter == '.' && *s != 0 && isNumber(s)) {
            int nextCharacter = fgetc(filePointer);
            ungetc(nextCharacter, filePointer);

            if (isdigit((unsigned char)nextCharacter)) {
                appendToLexeme(s, sizeof(s), thisCharacter, lineCounter, column, &startLine, &startColumn);
                columnCounterPosition++;
                continue;
            }
        }

        if (thisCharacter != ' ' &&
           thisCharacter != '\r' &&
           thisCharacter != ',' &&
           thisCharacter != '.' &&
           thisCharacter != ':' &&
           thisCharacter != '*' &&
           thisCharacter != '+' &&
           thisCharacter != '/' &&
           thisCharacter != '(' &&
           thisCharacter != ')') {
            appendToLexeme(s, sizeof(s), thisCharacter, lineCounter, column, &startLine, &startColumn);

        } else {
            if (*s != 0) {
                if (isCommentEntry(s)) {
                    memset(s, 0, sizeof(s));
                    while ((thisCharacter = fgetc(filePointer)) != '\n' && thisCharacter != EOF) {}
                    ungetc(thisCharacter, filePointer);
                    continue;
                }

                defineTokenCategory(s, startLine, startColumn);

                if (strcasecmp(s, "PIC") == 0 || strcasecmp(s, "PICTURE") == 0)
                    isInPictureString = true;

                memset(s, 0, sizeof(s));
            }

            if (thisCharacter == '.') {
                defineTokenCategory(".", lineCounter, column);
            }

            if (thisCharacter == ',') {
                addToken("COMMA", ",", lineCounter, column);
            }

            if (thisCharacter == ':') {
                addToken("COLON", ":", lineCounter, column);
            }

            if (thisCharacter == '(') {
                defineTokenCategory("(", lineCounter, column);
            }

            if (thisCharacter == ')') {
                defineTokenCategory(")", lineCounter, column);
            }

            if (thisCharacter == '*') {
                int nextCharacter = fgetc(filePointer);

                if (nextCharacter == '*') {
                    defineTokenCategory("**", lineCounter, column);
                    columnCounterPosition++;
                } else {
                    defineTokenCategory("*", lineCounter, column);

                    if (nextCharacter != EOF) {
                        ungetc(nextCharacter, filePointer);
                    }
                }
            }

            if (thisCharacter == '+') {
                defineTokenCategory("+", lineCounter, column);
            }

            if (thisCharacter == '/') {
                defineTokenCategory("/", lineCounter, column);
            }
        }

        columnCounterPosition++;
    }

    if (*s != 0) {
        defineTokenCategory(s, startLine, startColumn);
    }
    
    fclose(filePointer);
}