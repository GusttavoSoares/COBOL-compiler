#ifndef SEMANTIC_H
#define SEMANTIC_H

#include <stdbool.h>

typedef enum {
    SYM_VAR_NUMERIC,
    SYM_VAR_ALPHANUMERIC,
    SYM_VAR_GROUP,
    SYM_FILE,
    SYM_PARAGRAPH,
    SYM_SCREEN
} SymbolKind;

typedef struct {
    char *name;
    char *mips_label;
    SymbolKind kind;
    int level;
    int size_bytes;
    int decimal_places;
    bool is_signed;
    int occurs;
    bool is_defined;
} Symbol;

void sem_init(void);
void sem_free(void);

void sem_declare_file(const char *name);
void sem_declare_group(int level, const char *name, int occurs);
void sem_declare_var(int level, const char *name, const char *pic, int occurs);
void sem_declare_paragraph(const char *name);
void sem_declare_screen(const char *name);

void sem_check_var_exists(const char *name);
void sem_check_numeric(const char *name);
void sem_check_file_exists(const char *name);
void sem_register_paragraph_call(const char *name);
void sem_register_copybook(const char *name);

int sem_finalize(void);
Symbol *sem_lookup(const char *name);
void sem_print_table(void);

#endif