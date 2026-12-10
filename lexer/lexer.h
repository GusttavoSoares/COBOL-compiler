
#ifndef LEXER_H
#define LEXER_H

#include <stddef.h>

struct Token {
    char* tokencategory;
    char* lexeme;
    int line;
    int column;
};

struct TokenList {
    struct Token* items;
    size_t length;
    size_t capacity;
};

extern struct TokenList tokens;

void readCharByChar(char* file);
void freeTokens(void);
void lexer_reset(void);

#endif
