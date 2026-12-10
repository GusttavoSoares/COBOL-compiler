/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison implementation for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* C LALR(1) parser skeleton written by Richard Stallman, by
   simplifying the original so-called "semantic" parser.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

/* All symbols defined below should begin with yy or YY, to avoid
   infringing on user name space.  This should be done even for local
   variables, as they might otherwise be expanded by user macros.
   There are some unavoidable exceptions within include files to
   define necessary library symbols; they are noted "INFRINGES ON
   USER NAME SPACE" below.  */

/* Identify Bison output, and Bison version.  */
#define YYBISON 30802

/* Bison version string.  */
#define YYBISON_VERSION "3.8.2"

/* Skeleton name.  */
#define YYSKELETON_NAME "yacc.c"

/* Pure parsers.  */
#define YYPURE 0

/* Push parsers.  */
#define YYPUSH 0

/* Pull parsers.  */
#define YYPULL 1




/* First part of user prologue.  */
#line 3 "parser/parser.y"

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

#line 177 "parser/parser.tab.c"

# ifndef YY_CAST
#  ifdef __cplusplus
#   define YY_CAST(Type, Val) static_cast<Type> (Val)
#   define YY_REINTERPRET_CAST(Type, Val) reinterpret_cast<Type> (Val)
#  else
#   define YY_CAST(Type, Val) ((Type) (Val))
#   define YY_REINTERPRET_CAST(Type, Val) ((Type) (Val))
#  endif
# endif
# ifndef YY_NULLPTR
#  if defined __cplusplus
#   if 201103L <= __cplusplus
#    define YY_NULLPTR nullptr
#   else
#    define YY_NULLPTR 0
#   endif
#  else
#   define YY_NULLPTR ((void*)0)
#  endif
# endif

#include "parser.tab.h"
/* Symbol kind.  */
enum yysymbol_kind_t
{
  YYSYMBOL_YYEMPTY = -2,
  YYSYMBOL_YYEOF = 0,                      /* "end of file"  */
  YYSYMBOL_YYerror = 1,                    /* error  */
  YYSYMBOL_YYUNDEF = 2,                    /* "invalid token"  */
  YYSYMBOL_IDENTIFICATION = 3,             /* IDENTIFICATION  */
  YYSYMBOL_ENVIRONMENT = 4,                /* ENVIRONMENT  */
  YYSYMBOL_DATA = 5,                       /* DATA  */
  YYSYMBOL_PROCEDURE = 6,                  /* PROCEDURE  */
  YYSYMBOL_DIVISION = 7,                   /* DIVISION  */
  YYSYMBOL_SECTION = 8,                    /* SECTION  */
  YYSYMBOL_PROGRAM_ID = 9,                 /* PROGRAM_ID  */
  YYSYMBOL_CONFIGURATION = 10,             /* CONFIGURATION  */
  YYSYMBOL_INPUT_OUTPUT = 11,              /* INPUT_OUTPUT  */
  YYSYMBOL_FILE_TOKEN = 12,                /* FILE_TOKEN  */
  YYSYMBOL_WORKING_STORAGE = 13,           /* WORKING_STORAGE  */
  YYSYMBOL_LOCAL_STORAGE = 14,             /* LOCAL_STORAGE  */
  YYSYMBOL_LINKAGE = 15,                   /* LINKAGE  */
  YYSYMBOL_SCREEN = 16,                    /* SCREEN  */
  YYSYMBOL_SOURCE_COMPUTER = 17,           /* SOURCE_COMPUTER  */
  YYSYMBOL_OBJECT_COMPUTER = 18,           /* OBJECT_COMPUTER  */
  YYSYMBOL_SPECIAL_NAMES = 19,             /* SPECIAL_NAMES  */
  YYSYMBOL_DECIMAL_POINT = 20,             /* DECIMAL_POINT  */
  YYSYMBOL_FILE_CONTROL = 21,              /* FILE_CONTROL  */
  YYSYMBOL_IO_CONTROL = 22,                /* IO_CONTROL  */
  YYSYMBOL_SELECT = 23,                    /* SELECT  */
  YYSYMBOL_ASSIGN = 24,                    /* ASSIGN  */
  YYSYMBOL_LINE = 25,                      /* LINE  */
  YYSYMBOL_SEQUENTIAL = 26,                /* SEQUENTIAL  */
  YYSYMBOL_OF = 27,                        /* OF  */
  YYSYMBOL_FD = 28,                        /* FD  */
  YYSYMBOL_OR = 29,                        /* OR  */
  YYSYMBOL_AND = 30,                       /* AND  */
  YYSYMBOL_PIC = 31,                       /* PIC  */
  YYSYMBOL_PICTURE = 32,                   /* PICTURE  */
  YYSYMBOL_COMP = 33,                      /* COMP  */
  YYSYMBOL_VALUE = 34,                     /* VALUE  */
  YYSYMBOL_VALUES = 35,                    /* VALUES  */
  YYSYMBOL_REDEFINES = 36,                 /* REDEFINES  */
  YYSYMBOL_THRU = 37,                      /* THRU  */
  YYSYMBOL_USAGE = 38,                     /* USAGE  */
  YYSYMBOL_ROUNDED = 39,                   /* ROUNDED  */
  YYSYMBOL_COLUMN = 40,                    /* COLUMN  */
  YYSYMBOL_DISPLAY = 41,                   /* DISPLAY  */
  YYSYMBOL_ACCEPT = 42,                    /* ACCEPT  */
  YYSYMBOL_MOVE = 43,                      /* MOVE  */
  YYSYMBOL_TO = 44,                        /* TO  */
  YYSYMBOL_PERFORM = 45,                   /* PERFORM  */
  YYSYMBOL_VARYING = 46,                   /* VARYING  */
  YYSYMBOL_FROM = 47,                      /* FROM  */
  YYSYMBOL_FOR = 48,                       /* FOR  */
  YYSYMBOL_BY = 49,                        /* BY  */
  YYSYMBOL_UNTIL = 50,                     /* UNTIL  */
  YYSYMBOL_TIMES = 51,                     /* TIMES  */
  YYSYMBOL_END_PERFORM = 52,               /* END_PERFORM  */
  YYSYMBOL_IF = 53,                        /* IF  */
  YYSYMBOL_THEN = 54,                      /* THEN  */
  YYSYMBOL_ELSE = 55,                      /* ELSE  */
  YYSYMBOL_END_IF = 56,                    /* END_IF  */
  YYSYMBOL_ADD = 57,                       /* ADD  */
  YYSYMBOL_SUBTRACT = 58,                  /* SUBTRACT  */
  YYSYMBOL_MULTIPLY = 59,                  /* MULTIPLY  */
  YYSYMBOL_DIVIDE = 60,                    /* DIVIDE  */
  YYSYMBOL_COMPUTE = 61,                   /* COMPUTE  */
  YYSYMBOL_GIVING = 62,                    /* GIVING  */
  YYSYMBOL_INTO = 63,                      /* INTO  */
  YYSYMBOL_STOP = 64,                      /* STOP  */
  YYSYMBOL_RUN = 65,                       /* RUN  */
  YYSYMBOL_GOBACK = 66,                    /* GOBACK  */
  YYSYMBOL_EXIT_TOKEN = 67,                /* EXIT_TOKEN  */
  YYSYMBOL_CONTINUE = 68,                  /* CONTINUE  */
  YYSYMBOL_GO = 69,                        /* GO  */
  YYSYMBOL_INITIALIZE = 70,                /* INITIALIZE  */
  YYSYMBOL_ALPHANUMERIC_KW = 71,           /* ALPHANUMERIC_KW  */
  YYSYMBOL_NUMERIC_KW = 72,                /* NUMERIC_KW  */
  YYSYMBOL_CALL = 73,                      /* CALL  */
  YYSYMBOL_USING = 74,                     /* USING  */
  YYSYMBOL_COPY = 75,                      /* COPY  */
  YYSYMBOL_LENGTH = 76,                    /* LENGTH  */
  YYSYMBOL_END = 77,                       /* END  */
  YYSYMBOL_END_READ = 78,                  /* END_READ  */
  YYSYMBOL_PROGRAM = 79,                   /* PROGRAM  */
  YYSYMBOL_ZERO = 80,                      /* ZERO  */
  YYSYMBOL_ZEROS = 81,                     /* ZEROS  */
  YYSYMBOL_ZEROES = 82,                    /* ZEROES  */
  YYSYMBOL_SPACE = 83,                     /* SPACE  */
  YYSYMBOL_SPACES = 84,                    /* SPACES  */
  YYSYMBOL_DOT = 85,                       /* DOT  */
  YYSYMBOL_COLON = 86,                     /* COLON  */
  YYSYMBOL_PLUS = 87,                      /* PLUS  */
  YYSYMBOL_MINUS = 88,                     /* MINUS  */
  YYSYMBOL_EQUAL = 89,                     /* EQUAL  */
  YYSYMBOL_LESS = 90,                      /* LESS  */
  YYSYMBOL_GREATER = 91,                   /* GREATER  */
  YYSYMBOL_THAN = 92,                      /* THAN  */
  YYSYMBOL_MULTIPLY_OP = 93,               /* MULTIPLY_OP  */
  YYSYMBOL_DIVIDE_OP = 94,                 /* DIVIDE_OP  */
  YYSYMBOL_POWER = 95,                     /* POWER  */
  YYSYMBOL_GREATERTHAN = 96,               /* GREATERTHAN  */
  YYSYMBOL_EQUALORLESS = 97,               /* EQUALORLESS  */
  YYSYMBOL_EQUALORGREATER = 98,            /* EQUALORGREATER  */
  YYSYMBOL_LPARENTHESIS = 99,              /* LPARENTHESIS  */
  YYSYMBOL_RPARENTHESIS = 100,             /* RPARENTHESIS  */
  YYSYMBOL_COMMA = 101,                    /* COMMA  */
  YYSYMBOL_IDENTIFIER = 102,               /* IDENTIFIER  */
  YYSYMBOL_NUMERIC = 103,                  /* NUMERIC  */
  YYSYMBOL_ALPHANUMERIC = 104,             /* ALPHANUMERIC  */
  YYSYMBOL_PIC_STRING = 105,               /* PIC_STRING  */
  YYSYMBOL_PARAGRAPH_NAME = 106,           /* PARAGRAPH_NAME  */
  YYSYMBOL_REMAINDER = 107,                /* REMAINDER  */
  YYSYMBOL_ON = 108,                       /* ON  */
  YYSYMBOL_SIZE = 109,                     /* SIZE  */
  YYSYMBOL_ERROR = 110,                    /* ERROR  */
  YYSYMBOL_FUNCTION = 111,                 /* FUNCTION  */
  YYSYMBOL_OCCURS = 112,                   /* OCCURS  */
  YYSYMBOL_INDEXED = 113,                  /* INDEXED  */
  YYSYMBOL_SET = 114,                      /* SET  */
  YYSYMBOL_SEARCH = 115,                   /* SEARCH  */
  YYSYMBOL_AT = 116,                       /* AT  */
  YYSYMBOL_WHEN = 117,                     /* WHEN  */
  YYSYMBOL_END_SEARCH = 118,               /* END_SEARCH  */
  YYSYMBOL_INSPECT = 119,                  /* INSPECT  */
  YYSYMBOL_TALLYING = 120,                 /* TALLYING  */
  YYSYMBOL_CHARACTERS = 121,               /* CHARACTERS  */
  YYSYMBOL_ALL = 122,                      /* ALL  */
  YYSYMBOL_BEFORE = 123,                   /* BEFORE  */
  YYSYMBOL_AFTER = 124,                    /* AFTER  */
  YYSYMBOL_INITIAL = 125,                  /* INITIAL  */
  YYSYMBOL_LEADING = 126,                  /* LEADING  */
  YYSYMBOL_REPLACING = 127,                /* REPLACING  */
  YYSYMBOL_FIRST = 128,                    /* FIRST  */
  YYSYMBOL_CONVERTING = 129,               /* CONVERTING  */
  YYSYMBOL_OPEN = 130,                     /* OPEN  */
  YYSYMBOL_INPUT = 131,                    /* INPUT  */
  YYSYMBOL_OUTPUT = 132,                   /* OUTPUT  */
  YYSYMBOL_EXTEND = 133,                   /* EXTEND  */
  YYSYMBOL_IO = 134,                       /* IO  */
  YYSYMBOL_CLOSE = 135,                    /* CLOSE  */
  YYSYMBOL_WRITE = 136,                    /* WRITE  */
  YYSYMBOL_READ = 137,                     /* READ  */
  YYSYMBOL_REWRITE = 138,                  /* REWRITE  */
  YYSYMBOL_ORGANIZATION = 139,             /* ORGANIZATION  */
  YYSYMBOL_ACCESS = 140,                   /* ACCESS  */
  YYSYMBOL_MODE = 141,                     /* MODE  */
  YYSYMBOL_DYNAMIC = 142,                  /* DYNAMIC  */
  YYSYMBOL_RECORD = 143,                   /* RECORD  */
  YYSYMBOL_KEY = 144,                      /* KEY  */
  YYSYMBOL_ALTERNATE = 145,                /* ALTERNATE  */
  YYSYMBOL_STATUS = 146,                   /* STATUS  */
  YYSYMBOL_IS = 147,                       /* IS  */
  YYSYMBOL_BLOCK = 148,                    /* BLOCK  */
  YYSYMBOL_CONTAINS = 149,                 /* CONTAINS  */
  YYSYMBOL_RECORDS = 150,                  /* RECORDS  */
  YYSYMBOL_START = 151,                    /* START  */
  YYSYMBOL_INVALID = 152,                  /* INVALID  */
  YYSYMBOL_NOT = 153,                      /* NOT  */
  YYSYMBOL_WITH = 154,                     /* WITH  */
  YYSYMBOL_NO = 155,                       /* NO  */
  YYSYMBOL_ADVANCING = 156,                /* ADVANCING  */
  YYSYMBOL_EVALUATE = 157,                 /* EVALUATE  */
  YYSYMBOL_OTHER = 158,                    /* OTHER  */
  YYSYMBOL_END_EVALUATE = 159,             /* END_EVALUATE  */
  YYSYMBOL_TRUE_KW = 160,                  /* TRUE_KW  */
  YYSYMBOL_FALSE_KW = 161,                 /* FALSE_KW  */
  YYSYMBOL_ASCENDING = 162,                /* ASCENDING  */
  YYSYMBOL_DESCENDING = 163,               /* DESCENDING  */
  YYSYMBOL_DUPLICATES = 164,               /* DUPLICATES  */
  YYSYMBOL_ALTER = 165,                    /* ALTER  */
  YYSYMBOL_PROCEED = 166,                  /* PROCEED  */
  YYSYMBOL_UNSTRING = 167,                 /* UNSTRING  */
  YYSYMBOL_DELIMITED = 168,                /* DELIMITED  */
  YYSYMBOL_END_UNSTRING = 169,             /* END_UNSTRING  */
  YYSYMBOL_CRT = 170,                      /* CRT  */
  YYSYMBOL_CURSOR = 171,                   /* CURSOR  */
  YYSYMBOL_END_WRITE = 172,                /* END_WRITE  */
  YYSYMBOL_END_START = 173,                /* END_START  */
  YYSYMBOL_CORRESPONDING = 174,            /* CORRESPONDING  */
  YYSYMBOL_SD = 175,                       /* SD  */
  YYSYMBOL_SORT = 176,                     /* SORT  */
  YYSYMBOL_BLANK = 177,                    /* BLANK  */
  YYSYMBOL_NOT_EXC_AT = 178,               /* NOT_EXC_AT  */
  YYSYMBOL_NOT_EXC_SIZE = 179,             /* NOT_EXC_SIZE  */
  YYSYMBOL_NOT_EXC_INVALID = 180,          /* NOT_EXC_INVALID  */
  YYSYMBOL_IF_WITHOUT_ELSE = 181,          /* IF_WITHOUT_ELSE  */
  YYSYMBOL_YYACCEPT = 182,                 /* $accept  */
  YYSYMBOL_prog = 183,                     /* prog  */
  YYSYMBOL_end_program = 184,              /* end_program  */
  YYSYMBOL_divisions = 185,                /* divisions  */
  YYSYMBOL_identification_division = 186,  /* identification_division  */
  YYSYMBOL_environment_division = 187,     /* environment_division  */
  YYSYMBOL_environment_sections = 188,     /* environment_sections  */
  YYSYMBOL_configuration_section = 189,    /* configuration_section  */
  YYSYMBOL_configuration_paragraphs = 190, /* configuration_paragraphs  */
  YYSYMBOL_special_names_paragraph = 191,  /* special_names_paragraph  */
  YYSYMBOL_special_names_clauses = 192,    /* special_names_clauses  */
  YYSYMBOL_special_names_clause = 193,     /* special_names_clause  */
  YYSYMBOL_para_ref = 194,                 /* para_ref  */
  YYSYMBOL_alter_statement = 195,          /* alter_statement  */
  YYSYMBOL_unstring_delim = 196,           /* unstring_delim  */
  YYSYMBOL_unstring_delims = 197,          /* unstring_delims  */
  YYSYMBOL_unstring_end = 198,             /* unstring_end  */
  YYSYMBOL_unstring_statement = 199,       /* unstring_statement  */
  YYSYMBOL_200_1 = 200,                    /* $@1  */
  YYSYMBOL_201_2 = 201,                    /* $@2  */
  YYSYMBOL_input_output_section = 202,     /* input_output_section  */
  YYSYMBOL_input_output_paragraphs = 203,  /* input_output_paragraphs  */
  YYSYMBOL_file_control_section = 204,     /* file_control_section  */
  YYSYMBOL_select_clauses = 205,           /* select_clauses  */
  YYSYMBOL_select_clause = 206,            /* select_clause  */
  YYSYMBOL_assign_target = 207,            /* assign_target  */
  YYSYMBOL_select_options = 208,           /* select_options  */
  YYSYMBOL_fd_clauses = 209,               /* fd_clauses  */
  YYSYMBOL_open_statement = 210,           /* open_statement  */
  YYSYMBOL_open_items = 211,               /* open_items  */
  YYSYMBOL_literal_val = 212,              /* literal_val  */
  YYSYMBOL_open_item = 213,                /* open_item  */
  YYSYMBOL_open_output_files = 214,        /* open_output_files  */
  YYSYMBOL_open_input_files = 215,         /* open_input_files  */
  YYSYMBOL_open_extend_files = 216,        /* open_extend_files  */
  YYSYMBOL_open_io_files = 217,            /* open_io_files  */
  YYSYMBOL_data_division = 218,            /* data_division  */
  YYSYMBOL_data_sections = 219,            /* data_sections  */
  YYSYMBOL_screen_section = 220,           /* screen_section  */
  YYSYMBOL_screen_entries = 221,           /* screen_entries  */
  YYSYMBOL_screen_entry = 222,             /* screen_entry  */
  YYSYMBOL_screen_clauses = 223,           /* screen_clauses  */
  YYSYMBOL_screen_clause = 224,            /* screen_clause  */
  YYSYMBOL_file_section = 225,             /* file_section  */
  YYSYMBOL_226_3 = 226,                    /* $@3  */
  YYSYMBOL_file_descriptions = 227,        /* file_descriptions  */
  YYSYMBOL_file_description = 228,         /* file_description  */
  YYSYMBOL_229_4 = 229,                    /* $@4  */
  YYSYMBOL_230_5 = 230,                    /* $@5  */
  YYSYMBOL_sort_dir = 231,                 /* sort_dir  */
  YYSYMBOL_opt_on = 232,                   /* opt_on  */
  YYSYMBOL_opt_is = 233,                   /* opt_is  */
  YYSYMBOL_sort_key_clause = 234,          /* sort_key_clause  */
  YYSYMBOL_sort_key_clauses = 235,         /* sort_key_clauses  */
  YYSYMBOL_sort_key_list = 236,            /* sort_key_list  */
  YYSYMBOL_sort_statement = 237,           /* sort_statement  */
  YYSYMBOL_238_6 = 238,                    /* $@6  */
  YYSYMBOL_working_storage_section = 239,  /* working_storage_section  */
  YYSYMBOL_240_7 = 240,                    /* $@7  */
  YYSYMBOL_local_storage_section = 241,    /* local_storage_section  */
  YYSYMBOL_242_8 = 242,                    /* $@8  */
  YYSYMBOL_linkage_section = 243,          /* linkage_section  */
  YYSYMBOL_244_9 = 244,                    /* $@9  */
  YYSYMBOL_data_declarations = 245,        /* data_declarations  */
  YYSYMBOL_copy_statement = 246,           /* copy_statement  */
  YYSYMBOL_data_declaration = 247,         /* data_declaration  */
  YYSYMBOL_data_name_opt = 248,            /* data_name_opt  */
  YYSYMBOL_data_clauses = 249,             /* data_clauses  */
  YYSYMBOL_data_clause = 250,              /* data_clause  */
  YYSYMBOL_index_names = 251,              /* index_names  */
  YYSYMBOL_value_entries = 252,            /* value_entries  */
  YYSYMBOL_value_entry = 253,              /* value_entry  */
  YYSYMBOL_data_level = 254,               /* data_level  */
  YYSYMBOL_picture = 255,                  /* picture  */
  YYSYMBOL_expression = 256,               /* expression  */
  YYSYMBOL_procedure_division = 257,       /* procedure_division  */
  YYSYMBOL_258_10 = 258,                   /* $@10  */
  YYSYMBOL_procedure_using = 259,          /* procedure_using  */
  YYSYMBOL_procedure_body = 260,           /* procedure_body  */
  YYSYMBOL_paragraph = 261,                /* paragraph  */
  YYSYMBOL_statement = 262,                /* statement  */
  YYSYMBOL_exit_statement = 263,           /* exit_statement  */
  YYSYMBOL_continue_statement = 264,       /* continue_statement  */
  YYSYMBOL_goto_statement = 265,           /* goto_statement  */
  YYSYMBOL_initialize_statement = 266,     /* initialize_statement  */
  YYSYMBOL_initialize_replacing = 267,     /* initialize_replacing  */
  YYSYMBOL_initialize_replacing_items = 268, /* initialize_replacing_items  */
  YYSYMBOL_initialize_replacing_item = 269, /* initialize_replacing_item  */
  YYSYMBOL_call_statement = 270,           /* call_statement  */
  YYSYMBOL_call_using = 271,               /* call_using  */
  YYSYMBOL_call_args = 272,                /* call_args  */
  YYSYMBOL_call_arg = 273,                 /* call_arg  */
  YYSYMBOL_read_head = 274,                /* read_head  */
  YYSYMBOL_read_statement = 275,           /* read_statement  */
  YYSYMBOL_read_at_end_clauses = 276,      /* read_at_end_clauses  */
  YYSYMBOL_at_end_head = 277,              /* at_end_head  */
  YYSYMBOL_not_at_end_head = 278,          /* not_at_end_head  */
  YYSYMBOL_at_end_clause = 279,            /* at_end_clause  */
  YYSYMBOL_not_at_end_clause = 280,        /* not_at_end_clause  */
  YYSYMBOL_read_modifiers = 281,           /* read_modifiers  */
  YYSYMBOL_write_head = 282,               /* write_head  */
  YYSYMBOL_write_statement = 283,          /* write_statement  */
  YYSYMBOL_invalid_head = 284,             /* invalid_head  */
  YYSYMBOL_not_invalid_head = 285,         /* not_invalid_head  */
  YYSYMBOL_invalid_clause = 286,           /* invalid_clause  */
  YYSYMBOL_not_invalid_clause = 287,       /* not_invalid_clause  */
  YYSYMBOL_invalid_key_clauses = 288,      /* invalid_key_clauses  */
  YYSYMBOL_start_head = 289,               /* start_head  */
  YYSYMBOL_start_statement = 290,          /* start_statement  */
  YYSYMBOL_start_key = 291,                /* start_key  */
  YYSYMBOL_start_is = 292,                 /* start_is  */
  YYSYMBOL_start_to = 293,                 /* start_to  */
  YYSYMBOL_start_relation = 294,           /* start_relation  */
  YYSYMBOL_evaluate_head = 295,            /* evaluate_head  */
  YYSYMBOL_evaluate_statement = 296,       /* evaluate_statement  */
  YYSYMBOL_when_clauses = 297,             /* when_clauses  */
  YYSYMBOL_when_heads = 298,               /* when_heads  */
  YYSYMBOL_when_head = 299,                /* when_head  */
  YYSYMBOL_when_clause = 300,              /* when_clause  */
  YYSYMBOL_301_11 = 301,                   /* $@11  */
  YYSYMBOL_close_statement = 302,          /* close_statement  */
  YYSYMBOL_inspect_statement = 303,        /* inspect_statement  */
  YYSYMBOL_304_12 = 304,                   /* $@12  */
  YYSYMBOL_inspect_body = 305,             /* inspect_body  */
  YYSYMBOL_tally_list = 306,               /* tally_list  */
  YYSYMBOL_307_13 = 307,                   /* $@13  */
  YYSYMBOL_tally_items = 308,              /* tally_items  */
  YYSYMBOL_tally_item = 309,               /* tally_item  */
  YYSYMBOL_replacing_clauses = 310,        /* replacing_clauses  */
  YYSYMBOL_replacing_clause = 311,         /* replacing_clause  */
  YYSYMBOL_opt_initial = 312,              /* opt_initial  */
  YYSYMBOL_insp_delims = 313,              /* insp_delims  */
  YYSYMBOL_optional_rounded = 314,         /* optional_rounded  */
  YYSYMBOL_compute_body = 315,             /* compute_body  */
  YYSYMBOL_compute_statement = 316,        /* compute_statement  */
  YYSYMBOL_set_statement = 317,            /* set_statement  */
  YYSYMBOL_optional_then = 318,            /* optional_then  */
  YYSYMBOL_if_head = 319,                  /* if_head  */
  YYSYMBOL_else_head = 320,                /* else_head  */
  YYSYMBOL_if_statement = 321,             /* if_statement  */
  YYSYMBOL_statement_list = 322,           /* statement_list  */
  YYSYMBOL_display_at_clause = 323,        /* display_at_clause  */
  YYSYMBOL_display_statement = 324,        /* display_statement  */
  YYSYMBOL_perform_until_head = 325,       /* perform_until_head  */
  YYSYMBOL_perform_para_varying_head = 326, /* perform_para_varying_head  */
  YYSYMBOL_perform_inline_varying_head = 327, /* perform_inline_varying_head  */
  YYSYMBOL_perform_inline_varying_cond = 328, /* perform_inline_varying_cond  */
  YYSYMBOL_perform_inline_until_head = 329, /* perform_inline_until_head  */
  YYSYMBOL_perform_inline_until_cond = 330, /* perform_inline_until_cond  */
  YYSYMBOL_perform_statement = 331,        /* perform_statement  */
  YYSYMBOL_func_expr = 332,                /* func_expr  */
  YYSYMBOL_func_name = 333,                /* func_name  */
  YYSYMBOL_func_args = 334,                /* func_args  */
  YYSYMBOL_value = 335,                    /* value  */
  YYSYMBOL_cond_val = 336,                 /* cond_val  */
  YYSYMBOL_condition = 337,                /* condition  */
  YYSYMBOL_display_arguments = 338,        /* display_arguments  */
  YYSYMBOL_display_argument = 339,         /* display_argument  */
  YYSYMBOL_size_error_head = 340,          /* size_error_head  */
  YYSYMBOL_not_size_error_head = 341,      /* not_size_error_head  */
  YYSYMBOL_size_error_clause = 342,        /* size_error_clause  */
  YYSYMBOL_not_size_error_clause = 343,    /* not_size_error_clause  */
  YYSYMBOL_size_error_clauses = 344,       /* size_error_clauses  */
  YYSYMBOL_move_statement = 345,           /* move_statement  */
  YYSYMBOL_identifier_list = 346,          /* identifier_list  */
  YYSYMBOL_accept_from_fmt = 347,          /* accept_from_fmt  */
  YYSYMBOL_accept_statement = 348,         /* accept_statement  */
  YYSYMBOL_search_head = 349,              /* search_head  */
  YYSYMBOL_search_at_end = 350,            /* search_at_end  */
  YYSYMBOL_351_14 = 351,                   /* $@14  */
  YYSYMBOL_search_when = 352,              /* search_when  */
  YYSYMBOL_353_15 = 353,                   /* $@15  */
  YYSYMBOL_354_16 = 354,                   /* $@16  */
  YYSYMBOL_search_whens = 355,             /* search_whens  */
  YYSYMBOL_search_statement = 356,         /* search_statement  */
  YYSYMBOL_value_list = 357,               /* value_list  */
  YYSYMBOL_arith_body = 358,               /* arith_body  */
  YYSYMBOL_arithmetic_statement = 359,     /* arithmetic_statement  */
  YYSYMBOL_subscript = 360,                /* subscript  */
  YYSYMBOL_identifier_reference = 361,     /* identifier_reference  */
  YYSYMBOL_stop_statement = 362            /* stop_statement  */
};
typedef enum yysymbol_kind_t yysymbol_kind_t;




#ifdef short
# undef short
#endif

/* On compilers that do not define __PTRDIFF_MAX__ etc., make sure
   <limits.h> and (if available) <stdint.h> are included
   so that the code can choose integer types of a good width.  */

#ifndef __PTRDIFF_MAX__
# include <limits.h> /* INFRINGES ON USER NAME SPACE */
# if defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
#  include <stdint.h> /* INFRINGES ON USER NAME SPACE */
#  define YY_STDINT_H
# endif
#endif

/* Narrow types that promote to a signed type and that can represent a
   signed or unsigned integer of at least N bits.  In tables they can
   save space and decrease cache pressure.  Promoting to a signed type
   helps avoid bugs in integer arithmetic.  */

#ifdef __INT_LEAST8_MAX__
typedef __INT_LEAST8_TYPE__ yytype_int8;
#elif defined YY_STDINT_H
typedef int_least8_t yytype_int8;
#else
typedef signed char yytype_int8;
#endif

#ifdef __INT_LEAST16_MAX__
typedef __INT_LEAST16_TYPE__ yytype_int16;
#elif defined YY_STDINT_H
typedef int_least16_t yytype_int16;
#else
typedef short yytype_int16;
#endif

/* Work around bug in HP-UX 11.23, which defines these macros
   incorrectly for preprocessor constants.  This workaround can likely
   be removed in 2023, as HPE has promised support for HP-UX 11.23
   (aka HP-UX 11i v2) only through the end of 2022; see Table 2 of
   <https://h20195.www2.hpe.com/V2/getpdf.aspx/4AA4-7673ENW.pdf>.  */
#ifdef __hpux
# undef UINT_LEAST8_MAX
# undef UINT_LEAST16_MAX
# define UINT_LEAST8_MAX 255
# define UINT_LEAST16_MAX 65535
#endif

#if defined __UINT_LEAST8_MAX__ && __UINT_LEAST8_MAX__ <= __INT_MAX__
typedef __UINT_LEAST8_TYPE__ yytype_uint8;
#elif (!defined __UINT_LEAST8_MAX__ && defined YY_STDINT_H \
       && UINT_LEAST8_MAX <= INT_MAX)
typedef uint_least8_t yytype_uint8;
#elif !defined __UINT_LEAST8_MAX__ && UCHAR_MAX <= INT_MAX
typedef unsigned char yytype_uint8;
#else
typedef short yytype_uint8;
#endif

#if defined __UINT_LEAST16_MAX__ && __UINT_LEAST16_MAX__ <= __INT_MAX__
typedef __UINT_LEAST16_TYPE__ yytype_uint16;
#elif (!defined __UINT_LEAST16_MAX__ && defined YY_STDINT_H \
       && UINT_LEAST16_MAX <= INT_MAX)
typedef uint_least16_t yytype_uint16;
#elif !defined __UINT_LEAST16_MAX__ && USHRT_MAX <= INT_MAX
typedef unsigned short yytype_uint16;
#else
typedef int yytype_uint16;
#endif

#ifndef YYPTRDIFF_T
# if defined __PTRDIFF_TYPE__ && defined __PTRDIFF_MAX__
#  define YYPTRDIFF_T __PTRDIFF_TYPE__
#  define YYPTRDIFF_MAXIMUM __PTRDIFF_MAX__
# elif defined PTRDIFF_MAX
#  ifndef ptrdiff_t
#   include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  endif
#  define YYPTRDIFF_T ptrdiff_t
#  define YYPTRDIFF_MAXIMUM PTRDIFF_MAX
# else
#  define YYPTRDIFF_T long
#  define YYPTRDIFF_MAXIMUM LONG_MAX
# endif
#endif

#ifndef YYSIZE_T
# ifdef __SIZE_TYPE__
#  define YYSIZE_T __SIZE_TYPE__
# elif defined size_t
#  define YYSIZE_T size_t
# elif defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
#  include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  define YYSIZE_T size_t
# else
#  define YYSIZE_T unsigned
# endif
#endif

#define YYSIZE_MAXIMUM                                  \
  YY_CAST (YYPTRDIFF_T,                                 \
           (YYPTRDIFF_MAXIMUM < YY_CAST (YYSIZE_T, -1)  \
            ? YYPTRDIFF_MAXIMUM                         \
            : YY_CAST (YYSIZE_T, -1)))

#define YYSIZEOF(X) YY_CAST (YYPTRDIFF_T, sizeof (X))


/* Stored state numbers (used for stacks). */
typedef yytype_int16 yy_state_t;

/* State numbers in computations.  */
typedef int yy_state_fast_t;

#ifndef YY_
# if defined YYENABLE_NLS && YYENABLE_NLS
#  if ENABLE_NLS
#   include <libintl.h> /* INFRINGES ON USER NAME SPACE */
#   define YY_(Msgid) dgettext ("bison-runtime", Msgid)
#  endif
# endif
# ifndef YY_
#  define YY_(Msgid) Msgid
# endif
#endif


#ifndef YY_ATTRIBUTE_PURE
# if defined __GNUC__ && 2 < __GNUC__ + (96 <= __GNUC_MINOR__)
#  define YY_ATTRIBUTE_PURE __attribute__ ((__pure__))
# else
#  define YY_ATTRIBUTE_PURE
# endif
#endif

#ifndef YY_ATTRIBUTE_UNUSED
# if defined __GNUC__ && 2 < __GNUC__ + (7 <= __GNUC_MINOR__)
#  define YY_ATTRIBUTE_UNUSED __attribute__ ((__unused__))
# else
#  define YY_ATTRIBUTE_UNUSED
# endif
#endif

/* Suppress unused-variable warnings by "using" E.  */
#if ! defined lint || defined __GNUC__
# define YY_USE(E) ((void) (E))
#else
# define YY_USE(E) /* empty */
#endif

/* Suppress an incorrect diagnostic about yylval being uninitialized.  */
#if defined __GNUC__ && ! defined __ICC && 406 <= __GNUC__ * 100 + __GNUC_MINOR__
# if __GNUC__ * 100 + __GNUC_MINOR__ < 407
#  define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN                           \
    _Pragma ("GCC diagnostic push")                                     \
    _Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")
# else
#  define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN                           \
    _Pragma ("GCC diagnostic push")                                     \
    _Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")              \
    _Pragma ("GCC diagnostic ignored \"-Wmaybe-uninitialized\"")
# endif
# define YY_IGNORE_MAYBE_UNINITIALIZED_END      \
    _Pragma ("GCC diagnostic pop")
#else
# define YY_INITIAL_VALUE(Value) Value
#endif
#ifndef YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_END
#endif
#ifndef YY_INITIAL_VALUE
# define YY_INITIAL_VALUE(Value) /* Nothing. */
#endif

#if defined __cplusplus && defined __GNUC__ && ! defined __ICC && 6 <= __GNUC__
# define YY_IGNORE_USELESS_CAST_BEGIN                          \
    _Pragma ("GCC diagnostic push")                            \
    _Pragma ("GCC diagnostic ignored \"-Wuseless-cast\"")
# define YY_IGNORE_USELESS_CAST_END            \
    _Pragma ("GCC diagnostic pop")
#endif
#ifndef YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_END
#endif


#define YY_ASSERT(E) ((void) (0 && (E)))

#if !defined yyoverflow

/* The parser invokes alloca or malloc; define the necessary symbols.  */

# ifdef YYSTACK_USE_ALLOCA
#  if YYSTACK_USE_ALLOCA
#   ifdef __GNUC__
#    define YYSTACK_ALLOC __builtin_alloca
#   elif defined __BUILTIN_VA_ARG_INCR
#    include <alloca.h> /* INFRINGES ON USER NAME SPACE */
#   elif defined _AIX
#    define YYSTACK_ALLOC __alloca
#   elif defined _MSC_VER
#    include <malloc.h> /* INFRINGES ON USER NAME SPACE */
#    define alloca _alloca
#   else
#    define YYSTACK_ALLOC alloca
#    if ! defined _ALLOCA_H && ! defined EXIT_SUCCESS
#     include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
      /* Use EXIT_SUCCESS as a witness for stdlib.h.  */
#     ifndef EXIT_SUCCESS
#      define EXIT_SUCCESS 0
#     endif
#    endif
#   endif
#  endif
# endif

# ifdef YYSTACK_ALLOC
   /* Pacify GCC's 'empty if-body' warning.  */
#  define YYSTACK_FREE(Ptr) do { /* empty */; } while (0)
#  ifndef YYSTACK_ALLOC_MAXIMUM
    /* The OS might guarantee only one guard page at the bottom of the stack,
       and a page size can be as small as 4096 bytes.  So we cannot safely
       invoke alloca (N) if N exceeds 4096.  Use a slightly smaller number
       to allow for a few compiler-allocated temporary stack slots.  */
#   define YYSTACK_ALLOC_MAXIMUM 4032 /* reasonable circa 2006 */
#  endif
# else
#  define YYSTACK_ALLOC YYMALLOC
#  define YYSTACK_FREE YYFREE
#  ifndef YYSTACK_ALLOC_MAXIMUM
#   define YYSTACK_ALLOC_MAXIMUM YYSIZE_MAXIMUM
#  endif
#  if (defined __cplusplus && ! defined EXIT_SUCCESS \
       && ! ((defined YYMALLOC || defined malloc) \
             && (defined YYFREE || defined free)))
#   include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
#   ifndef EXIT_SUCCESS
#    define EXIT_SUCCESS 0
#   endif
#  endif
#  ifndef YYMALLOC
#   define YYMALLOC malloc
#   if ! defined malloc && ! defined EXIT_SUCCESS
void *malloc (YYSIZE_T); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
#  ifndef YYFREE
#   define YYFREE free
#   if ! defined free && ! defined EXIT_SUCCESS
void free (void *); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
# endif
#endif /* !defined yyoverflow */

#if (! defined yyoverflow \
     && (! defined __cplusplus \
         || (defined YYSTYPE_IS_TRIVIAL && YYSTYPE_IS_TRIVIAL)))

/* A type that is properly aligned for any stack member.  */
union yyalloc
{
  yy_state_t yyss_alloc;
  YYSTYPE yyvs_alloc;
};

/* The size of the maximum gap between one aligned stack and the next.  */
# define YYSTACK_GAP_MAXIMUM (YYSIZEOF (union yyalloc) - 1)

/* The size of an array large to enough to hold all stacks, each with
   N elements.  */
# define YYSTACK_BYTES(N) \
     ((N) * (YYSIZEOF (yy_state_t) + YYSIZEOF (YYSTYPE)) \
      + YYSTACK_GAP_MAXIMUM)

# define YYCOPY_NEEDED 1

/* Relocate STACK from its old location to the new one.  The
   local variables YYSIZE and YYSTACKSIZE give the old and new number of
   elements in the stack, and YYPTR gives the new location of the
   stack.  Advance YYPTR to a properly aligned location for the next
   stack.  */
# define YYSTACK_RELOCATE(Stack_alloc, Stack)                           \
    do                                                                  \
      {                                                                 \
        YYPTRDIFF_T yynewbytes;                                         \
        YYCOPY (&yyptr->Stack_alloc, Stack, yysize);                    \
        Stack = &yyptr->Stack_alloc;                                    \
        yynewbytes = yystacksize * YYSIZEOF (*Stack) + YYSTACK_GAP_MAXIMUM; \
        yyptr += yynewbytes / YYSIZEOF (*yyptr);                        \
      }                                                                 \
    while (0)

#endif

#if defined YYCOPY_NEEDED && YYCOPY_NEEDED
/* Copy COUNT objects from SRC to DST.  The source and destination do
   not overlap.  */
# ifndef YYCOPY
#  if defined __GNUC__ && 1 < __GNUC__
#   define YYCOPY(Dst, Src, Count) \
      __builtin_memcpy (Dst, Src, YY_CAST (YYSIZE_T, (Count)) * sizeof (*(Src)))
#  else
#   define YYCOPY(Dst, Src, Count)              \
      do                                        \
        {                                       \
          YYPTRDIFF_T yyi;                      \
          for (yyi = 0; yyi < (Count); yyi++)   \
            (Dst)[yyi] = (Src)[yyi];            \
        }                                       \
      while (0)
#  endif
# endif
#endif /* !YYCOPY_NEEDED */

/* YYFINAL -- State number of the termination state.  */
#define YYFINAL  6
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   2008

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  182
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  181
/* YYNRULES -- Number of rules.  */
#define YYNRULES  507
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  930

/* YYMAXUTOK -- Last valid token kind.  */
#define YYMAXUTOK   436


/* YYTRANSLATE(TOKEN-NUM) -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex, with out-of-bounds checking.  */
#define YYTRANSLATE(YYX)                                \
  (0 <= (YYX) && (YYX) <= YYMAXUTOK                     \
   ? YY_CAST (yysymbol_kind_t, yytranslate[YYX])        \
   : YYSYMBOL_YYUNDEF)

/* YYTRANSLATE[TOKEN-NUM] -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex.  */
static const yytype_uint8 yytranslate[] =
{
       0,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     1,     2,     3,     4,
       5,     6,     7,     8,     9,    10,    11,    12,    13,    14,
      15,    16,    17,    18,    19,    20,    21,    22,    23,    24,
      25,    26,    27,    28,    29,    30,    31,    32,    33,    34,
      35,    36,    37,    38,    39,    40,    41,    42,    43,    44,
      45,    46,    47,    48,    49,    50,    51,    52,    53,    54,
      55,    56,    57,    58,    59,    60,    61,    62,    63,    64,
      65,    66,    67,    68,    69,    70,    71,    72,    73,    74,
      75,    76,    77,    78,    79,    80,    81,    82,    83,    84,
      85,    86,    87,    88,    89,    90,    91,    92,    93,    94,
      95,    96,    97,    98,    99,   100,   101,   102,   103,   104,
     105,   106,   107,   108,   109,   110,   111,   112,   113,   114,
     115,   116,   117,   118,   119,   120,   121,   122,   123,   124,
     125,   126,   127,   128,   129,   130,   131,   132,   133,   134,
     135,   136,   137,   138,   139,   140,   141,   142,   143,   144,
     145,   146,   147,   148,   149,   150,   151,   152,   153,   154,
     155,   156,   157,   158,   159,   160,   161,   162,   163,   164,
     165,   166,   167,   168,   169,   170,   171,   172,   173,   174,
     175,   176,   177,   178,   179,   180,   181
};

#if YYDEBUG
/* YYRLINE[YYN] -- Source line where rule number YYN was defined.  */
static const yytype_int16 yyrline[] =
{
       0,   181,   181,   185,   186,   190,   191,   192,   193,   194,
     195,   196,   197,   201,   203,   208,   213,   214,   215,   219,
     224,   225,   226,   227,   231,   232,   236,   237,   241,   242,
     243,   244,   245,   246,   250,   251,   255,   262,   272,   273,
     277,   278,   282,   283,   287,   289,   287,   298,   303,   304,
     308,   312,   313,   317,   330,   331,   335,   336,   337,   338,
     339,   340,   341,   342,   343,   344,   345,   346,   347,   348,
     349,   350,   351,   352,   353,   357,   358,   359,   360,   361,
     365,   369,   370,   374,   375,   376,   377,   378,   379,   380,
     381,   382,   386,   387,   388,   389,   393,   394,   398,   399,
     403,   404,   408,   409,   413,   418,   419,   420,   421,   422,
     423,   427,   431,   432,   436,   437,   441,   442,   446,   447,
     448,   449,   450,   451,   452,   453,   454,   455,   464,   464,
     468,   469,   473,   473,   475,   475,   480,   481,   485,   486,
     490,   491,   495,   499,   500,   504,   505,   509,   509,   520,
     520,   524,   524,   528,   528,   532,   533,   534,   538,   542,
     546,   547,   551,   552,   556,   557,   558,   559,   560,   561,
     562,   563,   564,   565,   566,   567,   568,   569,   570,   571,
     572,   573,   577,   582,   590,   591,   592,   596,   597,   601,
     605,   606,   610,   616,   617,   618,   619,   620,   621,   625,
     625,   630,   631,   635,   636,   637,   638,   642,   643,   647,
     648,   649,   650,   651,   652,   653,   654,   655,   656,   657,
     658,   659,   660,   661,   662,   663,   664,   665,   666,   667,
     668,   669,   670,   671,   675,   676,   677,   678,   679,   683,
     687,   696,   705,   706,   710,   711,   715,   716,   720,   724,
     725,   729,   730,   731,   735,   736,   737,   741,   751,   752,
     753,   754,   755,   756,   760,   761,   762,   766,   767,   771,
     772,   776,   780,   784,   785,   786,   787,   788,   792,   793,
     802,   803,   804,   805,   809,   810,   814,   815,   819,   823,
     827,   828,   829,   833,   837,   838,   839,   843,   847,   848,
     852,   853,   857,   858,   859,   863,   867,   871,   872,   876,
     877,   881,   882,   883,   884,   885,   886,   887,   888,   892,
     892,   896,   900,   900,   905,   906,   907,   908,   917,   916,
     926,   927,   931,   932,   933,   937,   938,   942,   943,   944,
     945,   949,   950,   954,   955,   956,   960,   961,   965,   974,
     975,   979,   986,   996,   997,  1001,  1005,  1009,  1010,  1011,
    1012,  1016,  1017,  1021,  1022,  1023,  1024,  1028,  1029,  1030,
    1031,  1035,  1044,  1055,  1064,  1068,  1072,  1076,  1082,  1089,
    1094,  1099,  1103,  1112,  1113,  1114,  1115,  1116,  1117,  1118,
    1122,  1123,  1127,  1128,  1137,  1138,  1144,  1145,  1146,  1147,
    1148,  1149,  1150,  1151,  1152,  1153,  1154,  1161,  1167,  1176,
    1177,  1184,  1194,  1195,  1196,  1197,  1198,  1199,  1200,  1201,
    1202,  1203,  1204,  1205,  1206,  1207,  1208,  1209,  1210,  1211,
    1212,  1213,  1214,  1215,  1216,  1217,  1218,  1219,  1220,  1221,
    1226,  1227,  1228,  1229,  1233,  1242,  1243,  1247,  1248,  1252,
    1256,  1260,  1261,  1262,  1266,  1273,  1280,  1290,  1291,  1299,
    1310,  1311,  1315,  1321,  1327,  1336,  1337,  1341,  1342,  1342,
    1346,  1346,  1346,  1351,  1352,  1356,  1360,  1361,  1369,  1380,
    1386,  1392,  1398,  1404,  1410,  1416,  1422,  1428,  1434,  1440,
    1446,  1452,  1458,  1467,  1468,  1472,  1473,  1474,  1480,  1489,
    1490,  1496,  1502,  1508,  1514,  1520,  1529,  1530
};
#endif

/** Accessing symbol of state STATE.  */
#define YY_ACCESSING_SYMBOL(State) YY_CAST (yysymbol_kind_t, yystos[State])

#if YYDEBUG || 0
/* The user-facing name of the symbol whose (internal) number is
   YYSYMBOL.  No bounds checking.  */
static const char *yysymbol_name (yysymbol_kind_t yysymbol) YY_ATTRIBUTE_UNUSED;

/* YYTNAME[SYMBOL-NUM] -- String name of the symbol SYMBOL-NUM.
   First, the terminals, then, starting at YYNTOKENS, nonterminals.  */
static const char *const yytname[] =
{
  "\"end of file\"", "error", "\"invalid token\"", "IDENTIFICATION",
  "ENVIRONMENT", "DATA", "PROCEDURE", "DIVISION", "SECTION", "PROGRAM_ID",
  "CONFIGURATION", "INPUT_OUTPUT", "FILE_TOKEN", "WORKING_STORAGE",
  "LOCAL_STORAGE", "LINKAGE", "SCREEN", "SOURCE_COMPUTER",
  "OBJECT_COMPUTER", "SPECIAL_NAMES", "DECIMAL_POINT", "FILE_CONTROL",
  "IO_CONTROL", "SELECT", "ASSIGN", "LINE", "SEQUENTIAL", "OF", "FD", "OR",
  "AND", "PIC", "PICTURE", "COMP", "VALUE", "VALUES", "REDEFINES", "THRU",
  "USAGE", "ROUNDED", "COLUMN", "DISPLAY", "ACCEPT", "MOVE", "TO",
  "PERFORM", "VARYING", "FROM", "FOR", "BY", "UNTIL", "TIMES",
  "END_PERFORM", "IF", "THEN", "ELSE", "END_IF", "ADD", "SUBTRACT",
  "MULTIPLY", "DIVIDE", "COMPUTE", "GIVING", "INTO", "STOP", "RUN",
  "GOBACK", "EXIT_TOKEN", "CONTINUE", "GO", "INITIALIZE",
  "ALPHANUMERIC_KW", "NUMERIC_KW", "CALL", "USING", "COPY", "LENGTH",
  "END", "END_READ", "PROGRAM", "ZERO", "ZEROS", "ZEROES", "SPACE",
  "SPACES", "DOT", "COLON", "PLUS", "MINUS", "EQUAL", "LESS", "GREATER",
  "THAN", "MULTIPLY_OP", "DIVIDE_OP", "POWER", "GREATERTHAN",
  "EQUALORLESS", "EQUALORGREATER", "LPARENTHESIS", "RPARENTHESIS", "COMMA",
  "IDENTIFIER", "NUMERIC", "ALPHANUMERIC", "PIC_STRING", "PARAGRAPH_NAME",
  "REMAINDER", "ON", "SIZE", "ERROR", "FUNCTION", "OCCURS", "INDEXED",
  "SET", "SEARCH", "AT", "WHEN", "END_SEARCH", "INSPECT", "TALLYING",
  "CHARACTERS", "ALL", "BEFORE", "AFTER", "INITIAL", "LEADING",
  "REPLACING", "FIRST", "CONVERTING", "OPEN", "INPUT", "OUTPUT", "EXTEND",
  "IO", "CLOSE", "WRITE", "READ", "REWRITE", "ORGANIZATION", "ACCESS",
  "MODE", "DYNAMIC", "RECORD", "KEY", "ALTERNATE", "STATUS", "IS", "BLOCK",
  "CONTAINS", "RECORDS", "START", "INVALID", "NOT", "WITH", "NO",
  "ADVANCING", "EVALUATE", "OTHER", "END_EVALUATE", "TRUE_KW", "FALSE_KW",
  "ASCENDING", "DESCENDING", "DUPLICATES", "ALTER", "PROCEED", "UNSTRING",
  "DELIMITED", "END_UNSTRING", "CRT", "CURSOR", "END_WRITE", "END_START",
  "CORRESPONDING", "SD", "SORT", "BLANK", "NOT_EXC_AT", "NOT_EXC_SIZE",
  "NOT_EXC_INVALID", "IF_WITHOUT_ELSE", "$accept", "prog", "end_program",
  "divisions", "identification_division", "environment_division",
  "environment_sections", "configuration_section",
  "configuration_paragraphs", "special_names_paragraph",
  "special_names_clauses", "special_names_clause", "para_ref",
  "alter_statement", "unstring_delim", "unstring_delims", "unstring_end",
  "unstring_statement", "$@1", "$@2", "input_output_section",
  "input_output_paragraphs", "file_control_section", "select_clauses",
  "select_clause", "assign_target", "select_options", "fd_clauses",
  "open_statement", "open_items", "literal_val", "open_item",
  "open_output_files", "open_input_files", "open_extend_files",
  "open_io_files", "data_division", "data_sections", "screen_section",
  "screen_entries", "screen_entry", "screen_clauses", "screen_clause",
  "file_section", "$@3", "file_descriptions", "file_description", "$@4",
  "$@5", "sort_dir", "opt_on", "opt_is", "sort_key_clause",
  "sort_key_clauses", "sort_key_list", "sort_statement", "$@6",
  "working_storage_section", "$@7", "local_storage_section", "$@8",
  "linkage_section", "$@9", "data_declarations", "copy_statement",
  "data_declaration", "data_name_opt", "data_clauses", "data_clause",
  "index_names", "value_entries", "value_entry", "data_level", "picture",
  "expression", "procedure_division", "$@10", "procedure_using",
  "procedure_body", "paragraph", "statement", "exit_statement",
  "continue_statement", "goto_statement", "initialize_statement",
  "initialize_replacing", "initialize_replacing_items",
  "initialize_replacing_item", "call_statement", "call_using", "call_args",
  "call_arg", "read_head", "read_statement", "read_at_end_clauses",
  "at_end_head", "not_at_end_head", "at_end_clause", "not_at_end_clause",
  "read_modifiers", "write_head", "write_statement", "invalid_head",
  "not_invalid_head", "invalid_clause", "not_invalid_clause",
  "invalid_key_clauses", "start_head", "start_statement", "start_key",
  "start_is", "start_to", "start_relation", "evaluate_head",
  "evaluate_statement", "when_clauses", "when_heads", "when_head",
  "when_clause", "$@11", "close_statement", "inspect_statement", "$@12",
  "inspect_body", "tally_list", "$@13", "tally_items", "tally_item",
  "replacing_clauses", "replacing_clause", "opt_initial", "insp_delims",
  "optional_rounded", "compute_body", "compute_statement", "set_statement",
  "optional_then", "if_head", "else_head", "if_statement",
  "statement_list", "display_at_clause", "display_statement",
  "perform_until_head", "perform_para_varying_head",
  "perform_inline_varying_head", "perform_inline_varying_cond",
  "perform_inline_until_head", "perform_inline_until_cond",
  "perform_statement", "func_expr", "func_name", "func_args", "value",
  "cond_val", "condition", "display_arguments", "display_argument",
  "size_error_head", "not_size_error_head", "size_error_clause",
  "not_size_error_clause", "size_error_clauses", "move_statement",
  "identifier_list", "accept_from_fmt", "accept_statement", "search_head",
  "search_at_end", "$@14", "search_when", "$@15", "$@16", "search_whens",
  "search_statement", "value_list", "arith_body", "arithmetic_statement",
  "subscript", "identifier_reference", "stop_statement", YY_NULLPTR
};

static const char *
yysymbol_name (yysymbol_kind_t yysymbol)
{
  return yytname[yysymbol];
}
#endif

#define YYPACT_NINF (-612)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-406)

#define yytable_value_is_error(Yyn) \
  0

/* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
   STATE-NUM.  */
static const yytype_int16 yypact[] =
{
     152,    31,   221,   -34,   467,   183,  -612,   -28,  -612,   265,
     277,   311,   326,   342,  -612,   357,   270,   291,   310,   315,
     342,  -612,  -612,   324,   334,  -612,  -612,   327,   348,  -612,
     260,  -612,   479,   427,    -4,   408,  -612,  -612,   374,   381,
     461,   475,  -612,  -612,   489,   492,   494,   504,   506,  -612,
    -612,  -612,  -612,  -612,   416,   446,   327,  -612,  -612,  -612,
    -612,   469,   472,   487,   500,   515,   531,   533,  -612,  -612,
    -612,   394,  -612,   572,  -612,  -612,  -612,  -612,  -612,  -612,
    -612,   125,   446,   446,   470,   446,  1837,   327,  1236,    -5,
    1383,   969,  1068,  1837,  1837,   327,   495,  -612,    48,  -612,
     545,   327,  1837,  -612,    20,   327,   208,  1837,   476,   327,
     493,   522,   553,  1837,    14,  1837,   554,  -612,  -612,  -612,
    -612,  -612,  -612,  -612,  -612,  -612,  -612,  -612,   159,  -612,
     145,  -612,    65,  -612,   511,  -612,  -612,  -612,   -43,  -612,
    -612,  -612,  -612,  -612,  1383,  1383,  1383,  -612,  1383,  -612,
    -612,  -612,  -612,   519,  -612,   -43,  -612,  -612,   509,   637,
    -612,  -612,  -612,  -612,   556,  -612,   283,  -612,  -612,   446,
     294,   634,  -612,  -612,  -612,  -612,  -612,   559,   560,  -612,
    -612,   133,  -612,  -612,  -612,  1344,  -612,  -612,    22,  1837,
    1837,   621,   327,  -612,   384,  1383,   200,  -612,   608,   251,
     679,  1837,  -612,   239,  1837,   670,   617,   202,   629,  -612,
    -612,  -612,  -612,  -612,   563,   233,   596,   586,  -612,    41,
    -612,   571,  -612,   577,   578,   579,   581,   476,  -612,   408,
     641,  -612,   541,  -612,  -612,  -612,   640,  -612,  -612,  -612,
    -612,   612,   546,   -46,   542,   614,  -612,  -612,   523,  -612,
    -612,  -612,   520,  -612,   625,  -612,   538,   543,  1331,    35,
     511,  -612,  -612,   602,   603,   490,  -612,  -612,   536,  -612,
    -612,   858,   550,   550,   550,   960,   550,  1046,   635,   607,
    -612,   642,   643,   645,  -612,   647,  -612,   -15,   157,   157,
     157,  -612,  -612,   631,  -612,   505,  -612,   327,  -612,  -612,
    -612,  -612,   636,  1837,   304,   583,  1515,  -612,   632,  -612,
     692,   699,   327,   698,    14,   327,  -612,    51,  1383,  -612,
    1837,  1837,   459,  1553,  1578,  1837,  1837,  1837,    25,   397,
    1419,  1451,  -612,  -612,   703,   327,   327,  1837,  -612,   709,
     327,   327,  1837,  1837,  -612,   674,  -612,   540,  -612,   733,
    -612,  -612,  1837,   710,  -612,    93,  -612,   662,  -612,   663,
    -612,   676,  -612,   677,  -612,  1837,    10,   644,  -612,    -8,
     624,   685,  -612,  -612,  -612,   708,   653,  -612,  1218,  1218,
    -612,  1218,  1218,  -612,  -612,  -612,  -612,  -612,  1837,  1837,
      62,   728,  -612,  -612,  -612,  -612,  -612,  -612,   691,  -612,
     695,   696,  1218,  1218,  -612,  -612,  -612,  -612,  -612,  -612,
    -612,  -612,  -612,  -612,   526,   705,   716,   -14,   782,   717,
     720,  -612,   721,  -612,  -612,   722,  -612,    15,   446,  -612,
    1616,  -612,  1837,  1837,  -612,   654,   656,  -612,   723,   327,
     327,   408,  1837,  -612,   765,  -612,   182,  -612,  -612,  1837,
     539,  1837,   539,  1837,   539,   539,   539,   539,  -612,   755,
     638,  1641,  1677,  1837,   788,   971,  1119,  1143,  1213,  1283,
    1743,   275,  1839,  1855,  -612,   798,   275,  -612,  -612,   327,
     161,   185,  -612,   327,   205,   250,   767,   771,   185,   772,
    1709,   789,   790,   540,  -612,    33,   344,  -612,  -612,  -612,
    1837,   327,   455,  1837,  -612,  -612,  -612,  -612,  -612,  -612,
     738,  -612,    72,  -612,   180,   797,  -612,   793,  -612,   484,
    -612,   -17,  -612,  -612,  -612,  -612,  -612,   773,  -612,  1218,
    -612,   736,  -612,  1132,  -612,  1383,  -612,  -612,   758,   762,
     -59,   707,    79,     5,  -612,   754,   782,  -612,  -612,  -612,
     774,  -612,  -612,    52,   757,   753,   756,   441,   759,   327,
     327,   327,  -612,   308,  -612,  -612,   363,  1616,   443,   548,
    -612,   823,  -612,  -612,   711,  -612,  -612,   408,   408,   815,
    1837,  -612,   539,   539,   539,  -612,  1837,   539,  1837,   539,
    1837,   539,   539,  -612,  -612,  -612,  -612,  -612,  -612,  -612,
    -612,  -612,  -612,  -612,   629,   327,  -612,  -612,   629,   327,
    -612,   327,  -612,   327,   327,  -612,  1709,   480,  -612,  1837,
    1837,  -612,  1837,  1837,   733,  -612,  -612,   739,   817,   819,
    1837,  1837,  1837,   455,  -612,   825,  -612,  -612,   778,  -612,
    -612,  -612,   837,    14,  1741,  -612,  -612,   744,   781,  -612,
    -612,  -612,  -612,  1218,   550,  -612,  -612,  -612,   794,    91,
    -612,   787,  -612,  -612,   867,  -612,  -612,  -612,  -612,    77,
    -612,  -612,  -612,  -612,   395,  -612,  -612,  -612,  -612,  -612,
    -612,  -612,  -612,   323,  1616,  1616,  1616,  1616,  1616,  -612,
    1616,  1837,  -612,  1837,   847,   539,   539,   539,  -612,   185,
    -612,   185,   185,   185,   185,   471,  1709,  1709,  1709,  1709,
    1709,  -612,  -612,  -612,  -612,  -612,   455,  -612,  1837,   848,
     849,   853,  -612,  1837,  -612,  -612,  1837,  -612,  1837,  -612,
     138,  -612,   763,   842,  -612,  -612,  -612,   803,  -612,   862,
      39,    43,  -612,  1483,  1837,   807,    17,  -612,   809,   871,
     777,   779,   813,  -612,  -612,  -612,  -612,   510,   510,   838,
     838,   838,   443,  -612,   882,  1837,  -612,  -612,  -612,   827,
     829,  -612,   528,   528,   843,   843,   843,   455,   370,  -612,
    1837,  1837,  1837,  -612,  -612,  -612,  1741,   327,  -612,   327,
     835,  1218,  -612,   271,   796,  -612,   791,   799,  -612,  1837,
    1773,  1805,  -612,   905,  1805,  -612,  -612,  -612,   295,   892,
     845,   763,   763,   869,  -612,   901,   327,   327,  -612,  1837,
    1837,   370,  -612,   527,  -612,  -612,  -612,   527,  -612,   408,
     327,  -612,  -612,  -612,  -612,  -612,    96,   157,   850,   851,
     157,  -612,  1837,  1805,  1837,  -612,  1837,  -612,  -612,  -612,
    -612,   854,   855,   856,  -612,  -612,  -612,  -612,   527,  -612,
    -612,  -612,   830,   830,   527,   527,   527,   783,  -612,    40,
    -612,   857,   839,   811,  -612,  -612,  -612,  -612,  -612,  -612,
     527,   527,  -612,  1837,  1837,  -612,  -612,   816,  -612,     1,
     826,   822,   828,  -612,  -612,  -612,  -612,  -612,   101,   943,
    -612,  -612,    28,    -2,   112,   831,  -612,   868,  -612,   948,
    -612,  -612,  -612,  -612,     4,  -612,   874,   114,  -612,  -612,
    -612,  -612,  -612,   824,   877,   818,   832,  -612,   821,  -612
};

/* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
   Performed when YYTABLE does not specify something else to do.  Zero
   means the default is an error.  */
static const yytype_int16 yydefact[] =
{
       0,     0,     0,     4,     5,     0,     1,     0,     2,     0,
       0,     0,     6,     7,     8,     0,     0,     0,     0,   201,
       9,    10,    11,     0,     0,    16,   105,     0,     0,    12,
       0,     3,    15,   104,   499,   202,   457,   199,     0,     0,
       0,     0,    17,    18,     0,     0,     0,     0,     0,   110,
     106,   107,   108,   109,     0,     0,     0,   458,   203,    13,
      14,     0,     0,     0,     0,     0,     0,     0,   500,   495,
     496,     0,   459,   200,    20,    48,   128,   149,   151,   153,
     112,     0,     0,     0,   501,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,   507,   234,   239,
       0,     0,     0,   206,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,   231,   232,   220,
     233,   204,   205,   226,   227,   228,   229,   230,   261,   223,
     280,   222,   294,   224,     0,   225,   221,   219,   349,   213,
     217,   361,   216,   209,     0,     0,     0,   361,     0,   361,
     215,   210,   211,   467,   218,   493,   212,   214,    19,    47,
     130,   155,   155,   155,   111,   503,     0,   497,   498,     0,
       0,     0,   399,   400,   401,   402,   403,     0,     0,   394,
     397,     0,   404,   405,   444,   367,   440,   398,   462,     0,
       0,     0,     0,   375,   377,     0,     0,   409,     0,   353,
     417,     0,   476,     0,     0,     0,     0,     0,   346,   506,
     236,   237,   235,   238,     0,   242,   249,     0,   207,     0,
     465,     0,   322,     0,     0,     0,     0,    80,    81,   321,
     278,   273,     0,   305,    35,    34,     0,    44,   147,   268,
     260,     0,   285,     0,     0,   259,   361,   361,   264,   265,
     361,   361,   290,   291,   262,   281,   282,   295,     0,     0,
     319,   309,   307,     0,     0,     0,   361,   361,   451,   452,
     350,   357,   379,   380,   374,     0,   376,     0,     0,     0,
     494,     0,     0,     0,    21,     0,    49,   129,   150,   152,
     154,   189,   113,   116,   502,     0,   504,     0,   396,   395,
     391,   390,   408,     0,     0,     0,   369,   441,     0,   464,
       0,     0,     0,     0,     0,     0,   371,     0,     0,   418,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,   354,   355,     0,     0,     0,     0,   477,     0,
       0,     0,     0,     0,   347,     0,   240,     0,   241,     0,
     248,   208,     0,     0,   466,     0,    98,    93,    96,    92,
     100,    94,   102,    95,    82,     0,   257,   298,   293,     0,
       0,   138,   267,   284,   270,     0,   287,   258,   271,   272,
     266,   288,   289,   292,   263,   283,   296,   317,     0,     0,
       0,     0,   318,   311,   306,   308,   310,   361,     0,   446,
       0,     0,   449,   450,   453,   356,   359,   362,   361,   381,
     382,   468,   470,   473,     0,     0,     0,    25,     0,     0,
       0,   131,     0,   157,   156,   160,   116,     0,     0,   406,
       0,   442,     0,     0,   366,     0,     0,   443,   460,     0,
       0,   454,     0,   378,     0,   412,     0,   410,   411,     0,
     419,     0,   429,     0,   425,   423,   433,   434,   435,     0,
       0,     0,     0,     0,    85,    86,    87,    88,    89,    83,
      84,     0,    90,    91,   416,   415,     0,   437,   414,     0,
     346,   346,   478,     0,   346,   346,     0,     0,   346,   457,
       0,     0,     0,   243,   244,     0,   250,   251,   254,   351,
       0,     0,     0,     0,   323,    99,    97,   101,   103,   279,
       0,   275,     0,   299,     0,     0,    37,     0,   139,     0,
     143,   138,   269,   286,   312,   313,   315,     0,   316,   320,
     445,     0,   448,   358,   361,     0,   475,   474,     0,     0,
       0,     0,     0,     0,    26,     0,    50,    51,   132,   134,
       0,   161,   162,     0,     0,     0,     0,     0,     0,     0,
       0,     0,   114,     0,   117,   122,     0,     0,   392,     0,
     383,   364,   365,   368,     0,   461,   463,   455,   456,     0,
       0,   413,   420,   430,   424,   436,     0,   421,     0,   431,
       0,   426,   428,    85,    86,    87,    88,    89,    83,    84,
      90,    91,   439,   438,   346,     0,   479,   481,   346,     0,
     484,     0,   486,     0,     0,   490,     0,   348,   192,     0,
       0,   245,     0,     0,     0,   252,   352,   324,     0,     0,
       0,     0,     0,   325,   335,     0,   274,   276,     0,   302,
     303,   304,   300,     0,     0,   136,   137,     0,     0,   144,
     314,   447,   360,   469,   471,    22,    23,    29,     0,     0,
      33,     0,    24,    27,     0,    52,    75,    75,   158,     0,
     115,   120,   190,   191,     0,   123,   121,   126,   125,   127,
     118,   119,   505,     0,     0,     0,     0,     0,     0,   407,
       0,     0,   370,     0,     0,   422,   432,   427,   482,   346,
     483,   346,   346,   346,   346,     0,     0,     0,     0,     0,
       0,   246,   247,   256,   255,   253,     0,   328,     0,     0,
       0,     0,   336,     0,   277,   301,     0,    36,     0,    40,
       0,    38,   140,     0,   361,    28,    31,     0,    32,     0,
       0,     0,   166,     0,     0,     0,     0,   159,     0,     0,
       0,     0,     0,   163,   165,   124,   384,   385,   386,   387,
     388,   389,   393,   363,     0,     0,   480,   485,   487,   489,
     491,   193,   194,   195,   196,   197,   198,   326,     0,   343,
       0,     0,     0,   343,   297,    39,     0,     0,   141,     0,
       0,   472,    30,     0,     0,   155,     0,     0,   155,     0,
       0,   171,   184,   187,   173,   164,   167,   169,     0,   177,
       0,   140,   140,     0,   373,     0,     0,     0,   343,     0,
       0,   329,   330,   340,   343,   343,   343,   327,    41,    45,
     142,   145,   148,    54,    55,    56,     0,   133,     0,     0,
     135,   174,     0,   172,     0,   185,     0,   168,   170,   176,
     182,   180,     0,     0,   181,   372,   488,   492,   332,   343,
     343,   331,   341,   341,   338,   339,   337,    42,   146,     0,
      79,     0,     0,     0,   175,   186,   188,   183,   178,   179,
     333,   334,   342,     0,     0,    43,    46,     0,    53,     0,
       0,     0,     0,    78,    77,    76,   344,   345,     0,     0,
      59,    57,     0,     0,     0,     0,    71,     0,    61,     0,
      60,    58,    65,    63,     0,    67,     0,     0,    72,    62,
      66,    64,    68,    69,     0,     0,    70,    73,     0,    74
};

/* YYPGOTO[NTERM-NUM].  */
static const yytype_int16 yypgoto[] =
{
    -612,  -612,  -612,  -612,  -612,  -612,  -612,  -612,  -612,  -612,
    -612,   437,  -305,  -612,   195,  -612,  -612,  -612,  -612,  -612,
    -612,  -612,  -612,  -612,   444,  -612,  -612,   320,  -612,  -612,
    -327,   764,  -612,  -612,  -612,  -612,   977,  -612,  -612,  -612,
    -612,   566,  -612,  -612,  -612,  -612,  -612,  -612,  -612,  -612,
    -612,  -159,   477,  -612,  -612,  -612,  -612,  -612,  -612,  -612,
    -612,  -612,  -612,  -161,  -612,  -612,  -612,  -612,  -612,  -612,
    -567,  -570,   833,   331,  -577,   385,  -612,  -612,  -612,  -612,
     923,  -612,  -612,  -612,  -612,  -612,  -612,   518,  -612,  -612,
    -612,  -477,  -612,  -612,  -612,  -612,  -612,  -612,   751,  -612,
    -612,  -612,  -612,  -612,  -612,   752,   330,  -612,  -612,  -612,
    -612,  -612,  -612,  -612,  -612,  -612,  -612,   775,   780,  -612,
    -612,  -612,  -612,  -612,  -612,  -612,  -612,   193,   300,  -611,
     168,  -422,  -409,  -612,  -612,  -612,  -612,  -612,  -612,  -612,
    -144,   834,  -612,  -612,  -612,  -612,  -612,  -612,  -612,  -612,
    -480,  -612,  -612,   164,  -290,  -134,  -612,  -164,  -612,  -612,
    -612,   768,   883,  -612,   -94,  -612,  -612,  -612,  -612,  -612,
     618,  -612,  -612,  -612,  -612,   945,  -612,  -612,   -65,   -27,
    -612
};

/* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int16 yydefgoto[] =
{
       0,     2,     8,     3,     4,    12,    32,    42,   158,   284,
     543,   544,   236,   117,   729,   730,   886,   118,   370,   867,
      43,   159,   286,   546,   547,   835,   869,   740,   119,   227,
     474,   228,   359,   357,   361,   363,    13,    33,    49,   164,
     292,   427,   564,    50,   160,   287,   421,   666,   667,   647,
     519,   789,   520,   521,   830,   120,   371,    51,   161,    52,
     162,    53,   163,   288,   423,   424,   552,   669,   753,   851,
     801,   802,   425,   565,   617,    14,    58,    28,    73,   121,
     407,   123,   124,   125,   126,   348,   493,   494,   127,   350,
     496,   497,   128,   129,   245,   246,   247,   248,   249,   366,
     130,   131,   250,   251,   252,   253,   254,   132,   133,   368,
     514,   726,   642,   134,   135,   259,   260,   261,   262,   397,
     136,   137,   355,   504,   627,   778,   821,   822,   633,   634,
     883,   823,   345,   138,   139,   140,   333,   141,   408,   142,
     271,   306,   143,   144,   145,   146,   147,   148,   149,   150,
     568,   302,   569,   197,   198,   199,   185,   186,   266,   267,
     268,   269,   270,   151,    35,   576,   152,   153,   279,   534,
     413,   535,   734,   414,   154,   203,   155,   156,    71,   187,
     157
};

/* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
   positive, shift that token.  If negative, reduce the rule whose
   number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int16 yytable[] =
{
      36,   289,   290,   275,   477,   277,   540,   215,    57,   443,
     272,   273,   274,   419,   276,   229,   166,   167,   168,   625,
     170,   307,   722,    54,   912,   540,   899,   900,   217,    72,
     920,   374,   450,   452,   454,   455,   456,   457,     5,   705,
     554,   192,   657,     7,   794,   193,   555,   556,   794,   557,
     806,    16,   887,   909,   910,   558,   210,   648,   807,   559,
     188,   317,   560,   200,   516,   263,   264,   622,   208,   308,
     375,   606,   607,   510,    36,   610,   612,   554,   219,   615,
     330,   331,    36,   555,   556,   352,   557,   683,   658,   561,
     662,   518,   558,   211,   234,    55,   559,   458,   235,   560,
     562,   194,   378,   379,   295,   218,   381,   382,   555,   556,
     742,   743,   744,   745,   901,   746,   234,   200,   200,   200,
     235,   200,   402,   403,   795,   888,   561,   212,   798,   772,
     773,   774,   775,   776,   526,   623,   265,   670,   304,   431,
     913,   911,   437,   353,   602,   914,   921,   715,   902,   603,
     213,   445,   258,   511,   512,     1,   541,   542,   515,   582,
     420,   583,   747,   584,   808,   313,   722,   786,   200,   319,
     587,   589,   591,   592,   637,   541,   542,   804,   459,   889,
     890,   660,   796,   891,   446,   892,   796,   797,    57,   748,
     749,   797,   563,   736,   394,   698,   475,   478,   870,   700,
     344,   787,    57,   906,   757,   758,   759,   760,   761,   300,
     762,   330,   331,   501,   915,   527,   923,   242,   441,   638,
     502,     6,   503,   605,   344,   165,   661,    69,    70,   563,
     675,   845,   422,   843,   845,   301,   239,   240,   737,   750,
     751,   480,   481,   871,   344,   244,   484,   485,   907,   488,
     184,   342,   191,   529,   752,   202,   202,   206,   207,   916,
     291,   924,    56,    34,   533,   343,   216,   609,    15,   639,
     429,   222,    17,   845,   875,   241,   640,   233,   641,   237,
     330,   331,   581,   335,    18,    36,    56,    34,   444,   344,
     766,   200,   767,   768,   769,   770,   695,   242,   696,   318,
     697,   336,    34,   200,   200,   332,    56,    34,    36,    36,
     220,   242,   611,    36,    36,   171,   489,   255,    19,   172,
     173,   174,   175,   176,   680,   244,   177,   178,   847,   432,
     221,    10,    11,   681,    56,    34,   848,   243,   727,   244,
     337,    34,   179,   180,   433,   577,   578,   755,    11,   184,
     181,    56,    34,   310,   311,   593,   594,   595,   596,   597,
     347,   827,    38,   566,    39,   334,    23,   338,   339,   338,
      82,    83,    24,   833,   318,   834,    25,    34,   598,   599,
     171,    82,    83,   294,   172,   173,   174,   175,   176,    27,
     653,   177,   178,   495,   296,    26,   858,    21,    22,   182,
     183,   654,   864,   865,   866,    29,    34,   179,   180,    30,
     684,   685,    36,    36,    57,   181,   686,   687,   688,    31,
     171,   314,   393,   756,   172,   173,   174,   175,   176,    34,
     315,   177,   178,    37,   316,   600,   601,   880,   881,    44,
      45,    46,    47,    48,   319,   624,    34,   179,   180,   319,
      82,    83,   604,    57,    57,   181,   608,    57,    57,    59,
     256,    57,   257,   682,   182,   183,    60,   184,   434,    61,
     184,     9,    10,    11,   628,   593,   594,   595,   596,   597,
      81,    82,    83,    62,   447,   448,   460,   461,   462,    40,
      41,   818,   819,   463,    84,    85,   820,    63,   598,   599,
      64,   482,    65,   449,   182,   183,   486,   487,   200,    56,
      34,   699,    66,   498,    67,   701,   499,   702,    68,   703,
     704,   593,   594,   595,   596,   597,   281,   282,   283,   509,
     684,   685,   677,   678,   679,   171,   686,   687,   688,   172,
     173,   174,   175,   176,   598,   599,   177,   178,    69,    70,
      57,    57,   524,   525,    74,   600,   601,    75,   706,   707,
     209,    34,   179,   180,   708,   709,   710,   706,   707,   169,
     181,   771,    76,   708,   709,   710,   629,   630,    36,   330,
     331,   631,    36,   632,    36,    77,    36,    36,   674,   214,
     791,   428,    82,    83,   570,   230,   571,   572,   400,   401,
      78,   600,   601,   686,   687,   688,   579,   223,   224,   225,
     226,   491,   492,    86,    87,    88,    79,    89,    80,   182,
     183,   708,   709,   710,   231,    90,   320,   321,   258,    91,
      92,    93,    94,    95,   837,   278,    96,   840,    97,    98,
      99,   100,   101,   412,   536,   102,   645,   646,   689,   690,
     862,   863,   852,   853,   618,   232,   238,   103,   285,   291,
     498,   297,   298,   299,   626,   312,   341,   635,   344,   346,
     349,   351,    57,   354,    57,    57,    57,    57,   104,   356,
     358,   360,   586,   362,   369,   367,   105,   106,   365,   372,
     373,   107,   377,   829,   376,   320,   321,   322,   323,   324,
     244,   243,   108,   384,   325,   326,   327,   109,   110,   111,
     385,   398,   411,   399,   171,   265,   386,   340,   172,   173,
     174,   175,   176,   112,   412,   177,   178,   415,   416,   113,
     417,   570,   418,   426,   438,   430,   439,   114,   435,   115,
      34,   179,   180,   440,   694,   442,   171,   479,   116,   181,
     172,   173,   174,   175,   176,   328,   483,   177,   178,   500,
      36,   329,   831,   490,   505,   506,  -398,  -398,  -398,  -398,
    -398,   337,    34,   179,   180,  -398,  -398,  -398,   507,   508,
     618,   181,   495,   711,   712,   522,   713,   714,   498,   856,
     857,   513,   517,   518,   719,   720,   721,   523,   182,   183,
     528,   530,    57,   868,   531,   545,   532,   538,   731,   171,
     573,   574,   580,   172,   173,   174,   175,   176,   539,   548,
     177,   178,   549,   550,   551,   575,  -398,   585,   331,   613,
     182,   183,  -398,   614,  -398,    34,   179,   180,   619,   620,
     636,   643,   644,   655,   181,   650,   651,   656,   570,   570,
     570,   570,   570,   659,   570,   763,   664,   764,   672,   668,
     671,   673,   676,   691,   693,   717,   716,   692,   718,   723,
     618,   618,   618,   618,   618,  -399,  -399,  -399,  -399,  -399,
     724,   725,   779,   733,  -399,  -399,  -399,   783,   732,   738,
     784,   739,   785,   182,   183,   735,   765,   780,   781,    86,
      87,    88,   782,    89,   790,   792,   793,   803,   803,   805,
     788,    90,   809,   405,   406,    91,    92,    93,    94,    95,
     810,   811,    96,   812,    97,    98,    99,   100,   101,   815,
     813,   102,   814,   688,   816,  -399,   817,   832,   710,   836,
     838,  -399,   846,   849,   824,   825,   826,   850,   839,   854,
     731,   855,   885,   872,   873,   882,   877,   878,   879,   893,
     894,   895,   898,   841,   803,   803,   904,   903,   803,   908,
     918,   905,   105,   106,   919,   917,   922,   107,   925,   926,
     663,   828,   927,   859,   860,   929,   928,   741,   108,    20,
     665,   364,   553,   109,   110,   111,   122,   293,   649,   380,
     754,    86,    87,    88,   383,    89,   874,   803,   803,   112,
     876,   621,   409,    90,   861,   113,   777,    91,    92,    93,
      94,    95,   309,   114,    96,   115,    97,    98,    99,   100,
     101,   884,   537,   102,   116,   396,   404,   205,   280,   395,
       0,     0,     0,     0,     0,   171,     0,   896,   897,   172,
     173,   174,   175,   176,     0,     0,   177,   178,  -400,  -400,
    -400,  -400,  -400,     0,     0,     0,     0,  -400,  -400,  -400,
       0,    34,   179,   180,   105,   106,     0,     0,     0,   107,
     181,     0,     0,     0,     0,     0,     0,    86,    87,    88,
     108,    89,     0,     0,     0,   109,   110,   111,   410,    90,
       0,     0,     0,    91,    92,    93,    94,    95,     0,     0,
      96,   112,    97,    98,    99,   100,   101,   113,  -400,   102,
       0,     0,     0,     0,  -400,   114,     0,   115,     0,   182,
     183,     0,     0,     0,     0,     0,   116,     0,     0,     0,
       0,     0,     0,   201,   171,     0,     0,     0,   172,   173,
     174,   175,   176,     0,     0,   177,   178,     0,     0,     0,
     105,   106,     0,     0,     0,   107,     0,     0,     0,     0,
      34,   179,   180,    86,    87,    88,   108,    89,     0,   181,
       0,   109,   110,   111,     0,    90,     0,     0,   652,    91,
      92,    93,    94,    95,     0,     0,    96,   112,    97,    98,
      99,   100,   101,   113,     0,   102,  -401,  -401,  -401,  -401,
    -401,   114,     0,   115,     0,  -401,  -401,  -401,     0,     0,
       0,     0,   116,     0,     0,     0,     0,     0,   182,   183,
    -402,  -402,  -402,  -402,  -402,     0,     0,     0,     0,  -402,
    -402,  -402,   204,     0,     0,     0,   105,   106,     0,     0,
       0,   107,     0,     0,     0,     0,     0,     0,     0,    86,
      87,    88,   108,    89,     0,     0,  -401,   109,   110,   111,
       0,    90,  -401,     0,     0,    91,    92,    93,    94,    95,
       0,     0,    96,   112,    97,    98,    99,   100,   101,   113,
    -402,   102,     0,     0,     0,     0,  -402,   114,     0,   115,
    -403,  -403,  -403,  -403,  -403,     0,     0,     0,   116,  -403,
    -403,  -403,   171,     0,     0,     0,   172,   173,   174,   175,
     176,     0,     0,   177,   178,     0,     0,     0,     0,     0,
       0,     0,   105,   106,     0,     0,     0,   107,    34,   179,
     180,     0,     0,     0,     0,     0,     0,   181,   108,     0,
       0,     0,     0,   109,   110,   111,     0,     0,   189,     0,
    -403,     0,     0,     0,     0,     0,  -403,     0,     0,   112,
    -394,  -394,  -394,  -394,  -394,   113,     0,     0,     0,  -394,
    -394,  -394,     0,   114,     0,   115,     0,     0,     0,     0,
       0,     0,     0,     0,   116,     0,   182,   183,     0,     0,
       0,     0,     0,   387,     0,     0,     0,   171,     0,     0,
     190,   172,   173,   174,   175,   176,     0,     0,   177,   178,
     171,   388,   389,     0,   172,   173,   174,   175,   176,     0,
    -394,   177,   178,    34,   179,   180,  -394,     0,     0,     0,
       0,     0,   181,     0,     0,   303,    34,   179,   180,     0,
       0,     0,     0,     0,     0,   181,     0,     0,     0,   171,
     304,     0,     0,   172,   173,   174,   175,   176,     0,     0,
     177,   178,     0,     0,     0,     0,     0,     0,   390,     0,
       0,     0,   195,     0,   391,    34,   179,   180,     0,   392,
       0,   182,   183,     0,   181,   171,     0,     0,   305,   464,
     465,   466,   467,   468,   182,   183,   177,   178,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   195,     0,
       0,    34,   469,   470,     0,     0,     0,   171,     0,     0,
     181,   464,   465,   466,   467,   468,   196,     0,   177,   178,
       0,     0,     0,   182,   183,     0,     0,     0,     0,     0,
     195,     0,     0,    34,   469,   470,     0,     0,     0,   171,
       0,     0,   181,   172,   173,   174,   175,   176,     0,     0,
     177,   178,   471,     0,     0,     0,     0,     0,     0,   472,
     473,     0,     0,     0,     0,    34,   179,   180,     0,     0,
       0,   171,     0,     0,   181,   172,   173,   174,   175,   176,
       0,     0,   177,   178,   476,   799,     0,     0,     0,     0,
       0,   472,   473,     0,     0,     0,     0,    34,   179,   180,
       0,     0,     0,     0,     0,     0,   181,     0,     0,   171,
     800,     0,     0,   172,   173,   174,   175,   176,     0,     0,
     177,   178,     0,   182,   183,   451,     0,     0,     0,     0,
       0,     0,     0,     0,   171,    34,   179,   180,   172,   173,
     174,   175,   176,     0,   181,   177,   178,     0,     0,   436,
     453,     0,     0,     0,     0,   182,   183,     0,     0,     0,
      34,   179,   180,     0,     0,     0,     0,     0,     0,   181,
       0,     0,   171,     0,     0,     0,   172,   173,   174,   175,
     176,     0,     0,   177,   178,     0,     0,     0,     0,     0,
       0,     0,     0,   182,   183,   567,     0,   171,    34,   179,
     180,   172,   173,   174,   175,   176,     0,   181,   177,   178,
       0,     0,     0,   588,     0,     0,     0,     0,   182,   183,
       0,     0,     0,    34,   179,   180,     0,     0,     0,     0,
       0,     0,   181,   171,     0,     0,     0,   172,   173,   174,
     175,   176,     0,     0,   177,   178,     0,     0,     0,   590,
       0,     0,     0,     0,     0,     0,   182,   183,     0,    34,
     179,   180,     0,     0,     0,   171,     0,     0,   181,   172,
     173,   174,   175,   176,     0,     0,   177,   178,     0,     0,
       0,   182,   183,     0,     0,     0,     0,     0,   616,     0,
       0,    34,   179,   180,     0,     0,     0,   171,     0,     0,
     181,   172,   173,   174,   175,   176,     0,     0,   177,   178,
    -397,  -397,  -397,  -397,  -397,     0,     0,   182,   183,  -397,
    -397,  -397,     0,    34,   179,   180,     0,     0,     0,   171,
       0,     0,   181,   172,   173,   174,   175,   176,     0,     0,
     177,   178,     0,   728,     0,     0,     0,     0,     0,   182,
     183,     0,     0,     0,     0,    34,   179,   180,     0,     0,
       0,   171,     0,     0,   181,   172,   173,   174,   175,   176,
    -397,     0,   177,   178,     0,   842,  -397,     0,     0,     0,
       0,   182,   183,     0,     0,     0,   844,    34,   179,   180,
       0,     0,     0,   171,     0,     0,   181,   172,   173,   174,
     175,   176,     0,     0,   177,   178,  -404,  -404,  -404,  -404,
    -404,     0,     0,   182,   183,  -404,  -404,  -404,     0,    34,
     179,   180,  -405,  -405,  -405,  -405,  -405,     0,   181,     0,
       0,  -405,  -405,  -405,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,   182,   183,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,  -404,     0,     0,     0,
       0,     0,  -404,     0,     0,     0,     0,   182,   183,     0,
       0,     0,  -405,     0,     0,     0,     0,     0,  -405
};

static const yytype_int16 yycheck[] =
{
      27,   162,   163,   147,   331,   149,    20,   101,    35,   314,
     144,   145,   146,    28,   148,   109,    81,    82,    83,   496,
      85,   185,   633,    27,    26,    20,    25,    26,     8,    56,
      26,    77,   322,   323,   324,   325,   326,   327,     7,   616,
      25,    46,   101,    77,     5,    50,    31,    32,     5,    34,
      33,    79,    12,    25,    26,    40,     8,    74,    41,    44,
      87,   195,    47,    90,   369,   108,   109,    34,    95,    47,
     116,   480,   481,    63,   101,   484,   485,    25,   105,   488,
      29,    30,   109,    31,    32,    44,    34,   567,   147,    74,
      85,   108,    40,    45,   102,    99,    44,    72,   106,    47,
      85,   106,   246,   247,   169,    85,   250,   251,    31,    32,
      33,    34,    35,    36,   113,    38,   102,   144,   145,   146,
     106,   148,   266,   267,    85,    85,    74,    79,    85,   706,
     707,   708,   709,   710,    72,   102,   179,    85,   116,   303,
     142,   113,   306,   102,   471,   147,   142,   624,   147,   476,
     102,   100,   117,   143,   144,     3,   170,   171,   166,   449,
     175,   451,    85,   453,   147,   192,   777,    29,   195,   196,
     460,   461,   462,   463,   102,   170,   171,   744,   153,   139,
     140,   102,   143,   143,   318,   145,   143,   148,   215,   112,
     113,   148,   177,   102,   159,   604,   330,   331,   102,   608,
      39,    63,   229,   102,   684,   685,   686,   687,   688,    76,
     690,    29,    30,   120,   102,   153,   102,   152,   312,   147,
     127,     0,   129,    62,    39,   100,   147,   102,   103,   177,
     557,   801,    75,   800,   804,   102,    77,    78,   147,   162,
     163,   335,   336,   147,    39,   180,   340,   341,   147,   343,
      86,    49,    88,   397,   177,    91,    92,    93,    94,   147,
     103,   147,   101,   102,   408,    63,   102,    62,    85,    89,
     297,   107,     7,   843,   844,   116,    96,   113,    98,   115,
      29,    30,   100,    44,     7,   312,   101,   102,   315,    39,
     699,   318,   701,   702,   703,   704,   586,   152,   588,    99,
     590,    62,   102,   330,   331,    54,   101,   102,   335,   336,
     102,   152,    62,   340,   341,    76,   343,   172,     7,    80,
      81,    82,    83,    84,    16,   180,    87,    88,    33,    25,
     122,     5,     6,    25,   101,   102,    41,   178,   643,   180,
     101,   102,   103,   104,    40,   439,   440,   674,     6,   185,
     111,   101,   102,   189,   190,    80,    81,    82,    83,    84,
     127,   783,   102,   428,   104,   201,     9,   203,   204,   205,
      87,    88,   102,   102,    99,   104,    85,   102,   103,   104,
      76,    87,    88,   100,    80,    81,    82,    83,    84,    74,
     534,    87,    88,    49,   100,    85,   818,    12,    13,   160,
     161,   535,   824,   825,   826,    20,   102,   103,   104,    85,
      87,    88,   439,   440,   441,   111,    93,    94,    95,    85,
      76,    37,   258,   100,    80,    81,    82,    83,    84,   102,
      46,    87,    88,    85,    50,   160,   161,   859,   860,    12,
      13,    14,    15,    16,   471,   101,   102,   103,   104,   476,
      87,    88,   479,   480,   481,   111,   483,   484,   485,    85,
     130,   488,   132,   100,   160,   161,    85,   303,   304,     8,
     306,     4,     5,     6,   501,    80,    81,    82,    83,    84,
      86,    87,    88,     8,   320,   321,    89,    90,    91,    10,
      11,   121,   122,    96,   100,   101,   126,     8,   103,   104,
       8,   337,     8,    44,   160,   161,   342,   343,   535,   101,
     102,   605,     8,   349,     8,   609,   352,   611,   102,   613,
     614,    80,    81,    82,    83,    84,    17,    18,    19,   365,
      87,    88,   559,   560,   561,    76,    93,    94,    95,    80,
      81,    82,    83,    84,   103,   104,    87,    88,   102,   103,
     577,   578,   388,   389,    85,   160,   161,    85,    87,    88,
      65,   102,   103,   104,    93,    94,    95,    87,    88,    99,
     111,   100,    85,    93,    94,    95,   121,   122,   605,    29,
      30,   126,   609,   128,   611,    85,   613,   614,   147,    44,
     734,    86,    87,    88,   430,   102,   432,   433,   108,   109,
      85,   160,   161,    93,    94,    95,   442,   131,   132,   133,
     134,    71,    72,    41,    42,    43,    85,    45,    85,   160,
     161,    93,    94,    95,   102,    53,    87,    88,   117,    57,
      58,    59,    60,    61,   795,   116,    64,   798,    66,    67,
      68,    69,    70,   117,   118,    73,   162,   163,   100,   101,
     123,   124,   811,   812,   490,   102,   102,    85,    21,   103,
     496,    27,   103,   103,   500,    44,    49,   503,    39,   106,
      74,    85,   699,   102,   701,   702,   703,   704,   106,   102,
     102,   102,    44,   102,    44,   144,   114,   115,    47,    77,
     144,   119,    78,   787,   152,    87,    88,    89,    90,    91,
     180,   178,   130,    78,    96,    97,    98,   135,   136,   137,
     172,   109,    77,   110,    76,   179,   173,    47,    80,    81,
      82,    83,    84,   151,   117,    87,    88,    85,    85,   157,
      85,   567,    85,   102,   102,    99,    44,   165,   155,   167,
     102,   103,   104,    44,   580,    47,    76,    44,   176,   111,
      80,    81,    82,    83,    84,   147,    47,    87,    88,    49,
     787,   153,   789,    89,   102,   102,    87,    88,    89,    90,
      91,   101,   102,   103,   104,    96,    97,    98,   102,   102,
     616,   111,    49,   619,   620,    77,   622,   623,   624,   816,
     817,   147,   168,   108,   630,   631,   632,   144,   160,   161,
      72,   110,   829,   830,   109,    23,   110,   102,   644,    76,
     156,   155,    47,    80,    81,    82,    83,    84,   102,   102,
      87,    88,   102,   102,   102,   102,   147,    72,    30,    62,
     160,   161,   153,    62,    62,   102,   103,   104,    49,    49,
     102,    44,    49,    85,   111,    72,   110,    85,   684,   685,
     686,   687,   688,   146,   690,   691,   102,   693,   105,    85,
     103,   105,   103,    40,    49,    48,   127,   156,    49,    44,
     706,   707,   708,   709,   710,    87,    88,    89,    90,    91,
     102,    44,   718,   102,    96,    97,    98,   723,   144,   102,
     726,    24,   728,   160,   161,   101,    49,    49,    49,    41,
      42,    43,    49,    45,    62,   102,    44,   743,   744,   102,
     147,    53,   103,    55,    56,    57,    58,    59,    60,    61,
      49,   144,    64,   144,    66,    67,    68,    69,    70,   765,
     117,    73,    50,    95,   107,   147,   107,   102,    95,   143,
     149,   153,    37,    51,   780,   781,   782,   102,   149,    80,
     786,    50,   169,   103,   103,   125,   102,   102,   102,   102,
     121,   150,   146,   799,   800,   801,   144,   141,   804,    26,
     102,   143,   114,   115,    26,   144,   102,   119,   154,   102,
     543,   786,   164,   819,   820,   164,   154,   667,   130,    12,
     546,   227,   426,   135,   136,   137,    73,   164,   521,   248,
     669,    41,    42,    43,   252,    45,   842,   843,   844,   151,
     846,   493,    52,    53,   821,   157,   716,    57,    58,    59,
      60,    61,   188,   165,    64,   167,    66,    67,    68,    69,
      70,   863,   414,    73,   176,   260,   268,    92,   155,   259,
      -1,    -1,    -1,    -1,    -1,    76,    -1,   883,   884,    80,
      81,    82,    83,    84,    -1,    -1,    87,    88,    87,    88,
      89,    90,    91,    -1,    -1,    -1,    -1,    96,    97,    98,
      -1,   102,   103,   104,   114,   115,    -1,    -1,    -1,   119,
     111,    -1,    -1,    -1,    -1,    -1,    -1,    41,    42,    43,
     130,    45,    -1,    -1,    -1,   135,   136,   137,    52,    53,
      -1,    -1,    -1,    57,    58,    59,    60,    61,    -1,    -1,
      64,   151,    66,    67,    68,    69,    70,   157,   147,    73,
      -1,    -1,    -1,    -1,   153,   165,    -1,   167,    -1,   160,
     161,    -1,    -1,    -1,    -1,    -1,   176,    -1,    -1,    -1,
      -1,    -1,    -1,   174,    76,    -1,    -1,    -1,    80,    81,
      82,    83,    84,    -1,    -1,    87,    88,    -1,    -1,    -1,
     114,   115,    -1,    -1,    -1,   119,    -1,    -1,    -1,    -1,
     102,   103,   104,    41,    42,    43,   130,    45,    -1,   111,
      -1,   135,   136,   137,    -1,    53,    -1,    -1,    56,    57,
      58,    59,    60,    61,    -1,    -1,    64,   151,    66,    67,
      68,    69,    70,   157,    -1,    73,    87,    88,    89,    90,
      91,   165,    -1,   167,    -1,    96,    97,    98,    -1,    -1,
      -1,    -1,   176,    -1,    -1,    -1,    -1,    -1,   160,   161,
      87,    88,    89,    90,    91,    -1,    -1,    -1,    -1,    96,
      97,    98,   174,    -1,    -1,    -1,   114,   115,    -1,    -1,
      -1,   119,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    41,
      42,    43,   130,    45,    -1,    -1,   147,   135,   136,   137,
      -1,    53,   153,    -1,    -1,    57,    58,    59,    60,    61,
      -1,    -1,    64,   151,    66,    67,    68,    69,    70,   157,
     147,    73,    -1,    -1,    -1,    -1,   153,   165,    -1,   167,
      87,    88,    89,    90,    91,    -1,    -1,    -1,   176,    96,
      97,    98,    76,    -1,    -1,    -1,    80,    81,    82,    83,
      84,    -1,    -1,    87,    88,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   114,   115,    -1,    -1,    -1,   119,   102,   103,
     104,    -1,    -1,    -1,    -1,    -1,    -1,   111,   130,    -1,
      -1,    -1,    -1,   135,   136,   137,    -1,    -1,   122,    -1,
     147,    -1,    -1,    -1,    -1,    -1,   153,    -1,    -1,   151,
      87,    88,    89,    90,    91,   157,    -1,    -1,    -1,    96,
      97,    98,    -1,   165,    -1,   167,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   176,    -1,   160,   161,    -1,    -1,
      -1,    -1,    -1,    72,    -1,    -1,    -1,    76,    -1,    -1,
     174,    80,    81,    82,    83,    84,    -1,    -1,    87,    88,
      76,    90,    91,    -1,    80,    81,    82,    83,    84,    -1,
     147,    87,    88,   102,   103,   104,   153,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,   101,   102,   103,   104,    -1,
      -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,    -1,    76,
     116,    -1,    -1,    80,    81,    82,    83,    84,    -1,    -1,
      87,    88,    -1,    -1,    -1,    -1,    -1,    -1,   147,    -1,
      -1,    -1,    99,    -1,   153,   102,   103,   104,    -1,   158,
      -1,   160,   161,    -1,   111,    76,    -1,    -1,   154,    80,
      81,    82,    83,    84,   160,   161,    87,    88,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,   102,   103,   104,    -1,    -1,    -1,    76,    -1,    -1,
     111,    80,    81,    82,    83,    84,   153,    -1,    87,    88,
      -1,    -1,    -1,   160,   161,    -1,    -1,    -1,    -1,    -1,
      99,    -1,    -1,   102,   103,   104,    -1,    -1,    -1,    76,
      -1,    -1,   111,    80,    81,    82,    83,    84,    -1,    -1,
      87,    88,   153,    -1,    -1,    -1,    -1,    -1,    -1,   160,
     161,    -1,    -1,    -1,    -1,   102,   103,   104,    -1,    -1,
      -1,    76,    -1,    -1,   111,    80,    81,    82,    83,    84,
      -1,    -1,    87,    88,   153,   122,    -1,    -1,    -1,    -1,
      -1,   160,   161,    -1,    -1,    -1,    -1,   102,   103,   104,
      -1,    -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,    76,
     147,    -1,    -1,    80,    81,    82,    83,    84,    -1,    -1,
      87,    88,    -1,   160,   161,    92,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    76,   102,   103,   104,    80,    81,
      82,    83,    84,    -1,   111,    87,    88,    -1,    -1,   154,
      92,    -1,    -1,    -1,    -1,   160,   161,    -1,    -1,    -1,
     102,   103,   104,    -1,    -1,    -1,    -1,    -1,    -1,   111,
      -1,    -1,    76,    -1,    -1,    -1,    80,    81,    82,    83,
      84,    -1,    -1,    87,    88,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   160,   161,    99,    -1,    76,   102,   103,
     104,    80,    81,    82,    83,    84,    -1,   111,    87,    88,
      -1,    -1,    -1,    92,    -1,    -1,    -1,    -1,   160,   161,
      -1,    -1,    -1,   102,   103,   104,    -1,    -1,    -1,    -1,
      -1,    -1,   111,    76,    -1,    -1,    -1,    80,    81,    82,
      83,    84,    -1,    -1,    87,    88,    -1,    -1,    -1,    92,
      -1,    -1,    -1,    -1,    -1,    -1,   160,   161,    -1,   102,
     103,   104,    -1,    -1,    -1,    76,    -1,    -1,   111,    80,
      81,    82,    83,    84,    -1,    -1,    87,    88,    -1,    -1,
      -1,   160,   161,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,   102,   103,   104,    -1,    -1,    -1,    76,    -1,    -1,
     111,    80,    81,    82,    83,    84,    -1,    -1,    87,    88,
      87,    88,    89,    90,    91,    -1,    -1,   160,   161,    96,
      97,    98,    -1,   102,   103,   104,    -1,    -1,    -1,    76,
      -1,    -1,   111,    80,    81,    82,    83,    84,    -1,    -1,
      87,    88,    -1,   122,    -1,    -1,    -1,    -1,    -1,   160,
     161,    -1,    -1,    -1,    -1,   102,   103,   104,    -1,    -1,
      -1,    76,    -1,    -1,   111,    80,    81,    82,    83,    84,
     147,    -1,    87,    88,    -1,   122,   153,    -1,    -1,    -1,
      -1,   160,   161,    -1,    -1,    -1,   101,   102,   103,   104,
      -1,    -1,    -1,    76,    -1,    -1,   111,    80,    81,    82,
      83,    84,    -1,    -1,    87,    88,    87,    88,    89,    90,
      91,    -1,    -1,   160,   161,    96,    97,    98,    -1,   102,
     103,   104,    87,    88,    89,    90,    91,    -1,   111,    -1,
      -1,    96,    97,    98,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,   160,   161,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   147,    -1,    -1,    -1,
      -1,    -1,   153,    -1,    -1,    -1,    -1,   160,   161,    -1,
      -1,    -1,   147,    -1,    -1,    -1,    -1,    -1,   153
};

/* YYSTOS[STATE-NUM] -- The symbol kind of the accessing symbol of
   state STATE-NUM.  */
static const yytype_int16 yystos[] =
{
       0,     3,   183,   185,   186,     7,     0,    77,   184,     4,
       5,     6,   187,   218,   257,    85,    79,     7,     7,     7,
     218,   257,   257,     9,   102,    85,    85,    74,   259,   257,
      85,    85,   188,   219,   102,   346,   361,    85,   102,   104,
      10,    11,   189,   202,    12,    13,    14,    15,    16,   220,
     225,   239,   241,   243,    27,    99,   101,   361,   258,    85,
      85,     8,     8,     8,     8,     8,     8,     8,   102,   102,
     103,   360,   361,   260,    85,    85,    85,    85,    85,    85,
      85,    86,    87,    88,   100,   101,    41,    42,    43,    45,
      53,    57,    58,    59,    60,    61,    64,    66,    67,    68,
      69,    70,    73,    85,   106,   114,   115,   119,   130,   135,
     136,   137,   151,   157,   165,   167,   176,   195,   199,   210,
     237,   261,   262,   263,   264,   265,   266,   270,   274,   275,
     282,   283,   289,   290,   295,   296,   302,   303,   315,   316,
     317,   319,   321,   324,   325,   326,   327,   328,   329,   330,
     331,   345,   348,   349,   356,   358,   359,   362,   190,   203,
     226,   240,   242,   244,   221,   100,   360,   360,   360,    99,
     360,    76,    80,    81,    82,    83,    84,    87,    88,   103,
     104,   111,   160,   161,   335,   338,   339,   361,   361,   122,
     174,   335,    46,    50,   106,    99,   153,   335,   336,   337,
     361,   174,   335,   357,   174,   357,   335,   335,   361,    65,
       8,    45,    79,   102,    44,   346,   335,     8,    85,   361,
     102,   122,   335,   131,   132,   133,   134,   211,   213,   346,
     102,   102,   102,   335,   102,   106,   194,   335,   102,    77,
      78,   116,   152,   178,   180,   276,   277,   278,   279,   280,
     284,   285,   286,   287,   288,   172,   288,   288,   117,   297,
     298,   299,   300,   108,   109,   179,   340,   341,   342,   343,
     344,   322,   337,   337,   337,   322,   337,   322,   116,   350,
     344,    17,    18,    19,   191,    21,   204,   227,   245,   245,
     245,   103,   222,   254,   100,   360,   100,    27,   103,   103,
      76,   102,   333,   101,   116,   154,   323,   339,    47,   323,
     335,   335,    44,   361,    37,    46,    50,   337,    99,   361,
      87,    88,    89,    90,    91,    96,    97,    98,   147,   153,
      29,    30,    54,   318,   335,    44,    62,   101,   335,   335,
      47,    49,    49,    63,    39,   314,   106,   127,   267,    74,
     271,    85,    44,   102,   102,   304,   102,   215,   102,   214,
     102,   216,   102,   217,   213,    47,   281,   144,   291,    44,
     200,   238,    77,   144,    77,   116,   152,    78,   322,   322,
     280,   322,   322,   287,    78,   172,   173,    72,    90,    91,
     147,   153,   158,   335,   159,   300,   299,   301,   109,   110,
     108,   109,   322,   322,   343,    55,    56,   262,   320,    52,
      52,    77,   117,   352,   355,    85,    85,    85,    85,    28,
     175,   228,    75,   246,   247,   254,   102,   223,    86,   361,
      99,   339,    25,    40,   335,   155,   154,   339,   102,    44,
      44,   346,    47,   194,   361,   100,   337,   335,   335,    44,
     336,    92,   336,    92,   336,   336,   336,   336,    72,   153,
      89,    90,    91,    96,    80,    81,    82,    83,    84,   103,
     104,   153,   160,   161,   212,   337,   153,   212,   337,    44,
     346,   346,   335,    47,   346,   346,   335,   335,   346,   361,
      89,    71,    72,   268,   269,    49,   272,   273,   335,   335,
      49,   120,   127,   129,   305,   102,   102,   102,   102,   335,
      63,   143,   144,   147,   292,   166,   194,   168,   108,   232,
     234,   235,    77,   144,   335,   335,    72,   153,    72,   322,
     110,   109,   110,   322,   351,   353,   118,   352,   102,   102,
      20,   170,   171,   192,   193,    23,   205,   206,   102,   102,
     102,   102,   248,   223,    25,    31,    32,    34,    40,    44,
      47,    74,    85,   177,   224,   255,   360,    99,   332,   334,
     335,   335,   335,   156,   155,   102,   347,   346,   346,   335,
      47,   100,   336,   336,   336,    72,    44,   336,    92,   336,
      92,   336,   336,    80,    81,    82,    83,    84,   103,   104,
     160,   161,   212,   212,   361,    62,   314,   314,   361,    62,
     314,    62,   314,    62,    62,   314,    99,   256,   335,    49,
      49,   269,    34,   102,   101,   273,   335,   306,   361,   121,
     122,   126,   128,   310,   311,   335,   102,   102,   147,    89,
      96,    98,   294,    44,    49,   162,   163,   231,    74,   234,
      72,   110,    56,   322,   337,    85,    85,   101,   147,   146,
     102,   147,    85,   193,   102,   206,   229,   230,    85,   249,
      85,   103,   105,   105,   147,   212,   103,   361,   361,   361,
      16,    25,   100,   332,    87,    88,    93,    94,    95,   100,
     101,    40,   156,    49,   335,   336,   336,   336,   314,   346,
     314,   346,   346,   346,   346,   256,    87,    88,    93,    94,
      95,   335,   335,   335,   335,   273,   127,    48,    49,   335,
     335,   335,   311,    44,   102,    44,   293,   194,   122,   196,
     197,   335,   144,   102,   354,   101,   102,   147,   102,    24,
     209,   209,    33,    34,    35,    36,    38,    85,   112,   113,
     162,   163,   177,   250,   255,   212,   100,   332,   332,   332,
     332,   332,   332,   335,   335,    49,   314,   314,   314,   314,
     314,   100,   256,   256,   256,   256,   256,   310,   307,   335,
      49,    49,    49,   335,   335,   335,    29,    63,   147,   233,
      62,   322,   102,    44,     5,    85,   143,   148,    85,   122,
     147,   252,   253,   335,   252,   102,    33,    41,   147,   103,
      49,   144,   144,   117,    50,   335,   107,   107,   121,   122,
     126,   308,   309,   313,   335,   335,   335,   313,   196,   346,
     236,   361,   102,   102,   104,   207,   143,   245,   149,   149,
     245,   335,   122,   252,   101,   253,    37,    33,    41,    51,
     102,   251,   233,   233,    80,    50,   361,   361,   313,   335,
     335,   309,   123,   124,   313,   313,   313,   201,   361,   208,
     102,   147,   103,   103,   335,   253,   335,   102,   102,   102,
     313,   313,   125,   312,   312,   169,   198,    12,    85,   139,
     140,   143,   145,   102,   121,   150,   335,   335,   146,    25,
      26,   113,   147,   141,   144,   143,   102,   147,    26,    25,
      26,   113,    26,   142,   147,   102,   147,   144,   102,    26,
      26,   142,   102,   102,   147,   154,   102,   164,   154,   164
};

/* YYR1[RULE-NUM] -- Symbol kind of the left-hand side of rule RULE-NUM.  */
static const yytype_int16 yyr1[] =
{
       0,   182,   183,   184,   184,   185,   185,   185,   185,   185,
     185,   185,   185,   186,   186,   187,   188,   188,   188,   189,
     190,   190,   190,   190,   191,   191,   192,   192,   193,   193,
     193,   193,   193,   193,   194,   194,   195,   195,   196,   196,
     197,   197,   198,   198,   200,   201,   199,   202,   203,   203,
     204,   205,   205,   206,   207,   207,   208,   208,   208,   208,
     208,   208,   208,   208,   208,   208,   208,   208,   208,   208,
     208,   208,   208,   208,   208,   209,   209,   209,   209,   209,
     210,   211,   211,   212,   212,   212,   212,   212,   212,   212,
     212,   212,   213,   213,   213,   213,   214,   214,   215,   215,
     216,   216,   217,   217,   218,   219,   219,   219,   219,   219,
     219,   220,   221,   221,   222,   222,   223,   223,   224,   224,
     224,   224,   224,   224,   224,   224,   224,   224,   226,   225,
     227,   227,   229,   228,   230,   228,   231,   231,   232,   232,
     233,   233,   234,   235,   235,   236,   236,   238,   237,   240,
     239,   242,   241,   244,   243,   245,   245,   245,   246,   247,
     248,   248,   249,   249,   250,   250,   250,   250,   250,   250,
     250,   250,   250,   250,   250,   250,   250,   250,   250,   250,
     250,   250,   251,   251,   252,   252,   252,   253,   253,   254,
     255,   255,   256,   256,   256,   256,   256,   256,   256,   258,
     257,   259,   259,   260,   260,   260,   260,   261,   261,   262,
     262,   262,   262,   262,   262,   262,   262,   262,   262,   262,
     262,   262,   262,   262,   262,   262,   262,   262,   262,   262,
     262,   262,   262,   262,   263,   263,   263,   263,   263,   264,
     265,   266,   267,   267,   268,   268,   269,   269,   270,   271,
     271,   272,   272,   272,   273,   273,   273,   274,   275,   275,
     275,   275,   275,   275,   276,   276,   276,   277,   277,   278,
     278,   279,   280,   281,   281,   281,   281,   281,   282,   282,
     283,   283,   283,   283,   284,   284,   285,   285,   286,   287,
     288,   288,   288,   289,   290,   290,   290,   291,   292,   292,
     293,   293,   294,   294,   294,   295,   296,   297,   297,   298,
     298,   299,   299,   299,   299,   299,   299,   299,   299,   301,
     300,   302,   304,   303,   305,   305,   305,   305,   307,   306,
     308,   308,   309,   309,   309,   310,   310,   311,   311,   311,
     311,   312,   312,   313,   313,   313,   314,   314,   315,   316,
     316,   317,   317,   318,   318,   319,   320,   321,   321,   321,
     321,   322,   322,   323,   323,   323,   323,   324,   324,   324,
     324,   325,   326,   327,   328,   329,   330,   331,   331,   331,
     331,   331,   331,   332,   332,   332,   332,   332,   332,   332,
     333,   333,   334,   334,   335,   335,   335,   335,   335,   335,
     335,   335,   335,   335,   335,   335,   335,   335,   335,   336,
     336,   336,   337,   337,   337,   337,   337,   337,   337,   337,
     337,   337,   337,   337,   337,   337,   337,   337,   337,   337,
     337,   337,   337,   337,   337,   337,   337,   337,   337,   337,
     338,   338,   338,   338,   339,   340,   340,   341,   341,   342,
     343,   344,   344,   344,   345,   345,   345,   346,   346,   346,
     347,   347,   348,   348,   348,   349,   349,   350,   351,   350,
     353,   354,   352,   355,   355,   356,   357,   357,   357,   358,
     358,   358,   358,   358,   358,   358,   358,   358,   358,   358,
     358,   358,   358,   359,   359,   360,   360,   360,   360,   361,
     361,   361,   361,   361,   361,   361,   362,   362
};

/* YYR2[RULE-NUM] -- Number of symbols on the right-hand side of rule RULE-NUM.  */
static const yytype_int8 yyr2[] =
{
       0,     2,     2,     4,     0,     1,     2,     2,     2,     3,
       3,     3,     4,     7,     7,     4,     0,     2,     2,     4,
       0,     2,     5,     5,     4,     2,     1,     2,     3,     2,
       4,     3,     3,     2,     1,     1,     6,     4,     1,     2,
       1,     3,     0,     1,     0,     0,    10,     4,     0,     2,
       3,     1,     2,     7,     1,     1,     0,     3,     4,     3,
       4,     4,     5,     4,     5,     4,     5,     4,     5,     5,
       6,     4,     5,     7,     8,     0,     5,     5,     5,     4,
       2,     1,     2,     1,     1,     1,     1,     1,     1,     1,
       1,     1,     2,     2,     2,     2,     1,     2,     1,     2,
       1,     2,     1,     2,     4,     0,     2,     2,     2,     2,
       2,     4,     0,     2,     3,     4,     0,     2,     2,     2,
       2,     2,     1,     2,     3,     2,     2,     2,     0,     5,
       0,     2,     0,     6,     0,     6,     1,     1,     0,     1,
       0,     1,     5,     1,     2,     1,     2,     0,     8,     0,
       5,     0,     5,     0,     5,     0,     2,     2,     3,     4,
       0,     1,     0,     2,     2,     1,     1,     2,     3,     2,
       3,     2,     3,     2,     3,     4,     3,     2,     4,     4,
       3,     3,     1,     2,     1,     2,     3,     1,     3,     1,
       2,     2,     1,     3,     3,     3,     3,     3,     3,     0,
       6,     0,     2,     0,     2,     2,     2,     2,     3,     1,
       1,     1,     1,     1,     1,     1,     1,     1,     1,     1,
       1,     1,     1,     1,     1,     1,     1,     1,     1,     1,
       1,     1,     1,     1,     1,     2,     2,     2,     2,     1,
       3,     3,     0,     2,     1,     2,     3,     3,     3,     0,
       2,     1,     2,     3,     1,     3,     3,     3,     3,     2,
       2,     1,     2,     3,     1,     1,     2,     2,     1,     3,
       2,     2,     2,     0,     3,     2,     3,     4,     2,     4,
       1,     2,     2,     3,     2,     1,     3,     2,     2,     2,
       1,     1,     2,     3,     1,     2,     3,     5,     0,     1,
       0,     1,     1,     1,     1,     2,     3,     1,     2,     1,
       2,     2,     3,     3,     4,     3,     3,     2,     2,     0,
       3,     2,     0,     4,     2,     2,     4,     5,     0,     4,
       1,     2,     2,     3,     3,     1,     2,     5,     5,     5,
       4,     0,     1,     0,     4,     4,     0,     1,     5,     1,
       2,     4,     5,     0,     1,     3,     1,     2,     4,     3,
       5,     0,     2,     5,     3,     3,     2,     2,     5,     3,
       6,     3,     9,     8,     2,     2,     2,     2,     4,     2,
       2,     3,     3,     1,     3,     3,     3,     3,     3,     3,
       1,     1,     1,     3,     1,     2,     2,     1,     1,     1,
       1,     1,     1,     1,     1,     1,     3,     5,     2,     1,
       3,     3,     3,     4,     3,     3,     3,     1,     2,     3,
       4,     4,     5,     3,     4,     3,     4,     5,     4,     3,
       4,     4,     5,     3,     3,     3,     4,     3,     4,     4,
       1,     2,     3,     3,     1,     3,     2,     4,     3,     2,
       2,     1,     1,     2,     4,     5,     5,     1,     2,     3,
       0,     1,     2,     5,     3,     2,     3,     0,     0,     4,
       0,     0,     5,     1,     2,     4,     1,     2,     3,     5,
       7,     5,     6,     6,     5,     7,     5,     7,     9,     7,
       5,     7,     9,     1,     2,     1,     1,     3,     3,     1,
       3,     4,     6,     5,     6,     9,     2,     1
};


enum { YYENOMEM = -2 };

#define yyerrok         (yyerrstatus = 0)
#define yyclearin       (yychar = YYEMPTY)

#define YYACCEPT        goto yyacceptlab
#define YYABORT         goto yyabortlab
#define YYERROR         goto yyerrorlab
#define YYNOMEM         goto yyexhaustedlab


#define YYRECOVERING()  (!!yyerrstatus)

#define YYBACKUP(Token, Value)                                    \
  do                                                              \
    if (yychar == YYEMPTY)                                        \
      {                                                           \
        yychar = (Token);                                         \
        yylval = (Value);                                         \
        YYPOPSTACK (yylen);                                       \
        yystate = *yyssp;                                         \
        goto yybackup;                                            \
      }                                                           \
    else                                                          \
      {                                                           \
        yyerror (YY_("syntax error: cannot back up")); \
        YYERROR;                                                  \
      }                                                           \
  while (0)

/* Backward compatibility with an undocumented macro.
   Use YYerror or YYUNDEF. */
#define YYERRCODE YYUNDEF


/* Enable debugging if requested.  */
#if YYDEBUG

# ifndef YYFPRINTF
#  include <stdio.h> /* INFRINGES ON USER NAME SPACE */
#  define YYFPRINTF fprintf
# endif

# define YYDPRINTF(Args)                        \
do {                                            \
  if (yydebug)                                  \
    YYFPRINTF Args;                             \
} while (0)




# define YY_SYMBOL_PRINT(Title, Kind, Value, Location)                    \
do {                                                                      \
  if (yydebug)                                                            \
    {                                                                     \
      YYFPRINTF (stderr, "%s ", Title);                                   \
      yy_symbol_print (stderr,                                            \
                  Kind, Value); \
      YYFPRINTF (stderr, "\n");                                           \
    }                                                                     \
} while (0)


/*-----------------------------------.
| Print this symbol's value on YYO.  |
`-----------------------------------*/

static void
yy_symbol_value_print (FILE *yyo,
                       yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep)
{
  FILE *yyoutput = yyo;
  YY_USE (yyoutput);
  if (!yyvaluep)
    return;
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  YY_USE (yykind);
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}


/*---------------------------.
| Print this symbol on YYO.  |
`---------------------------*/

static void
yy_symbol_print (FILE *yyo,
                 yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep)
{
  YYFPRINTF (yyo, "%s %s (",
             yykind < YYNTOKENS ? "token" : "nterm", yysymbol_name (yykind));

  yy_symbol_value_print (yyo, yykind, yyvaluep);
  YYFPRINTF (yyo, ")");
}

/*------------------------------------------------------------------.
| yy_stack_print -- Print the state stack from its BOTTOM up to its |
| TOP (included).                                                   |
`------------------------------------------------------------------*/

static void
yy_stack_print (yy_state_t *yybottom, yy_state_t *yytop)
{
  YYFPRINTF (stderr, "Stack now");
  for (; yybottom <= yytop; yybottom++)
    {
      int yybot = *yybottom;
      YYFPRINTF (stderr, " %d", yybot);
    }
  YYFPRINTF (stderr, "\n");
}

# define YY_STACK_PRINT(Bottom, Top)                            \
do {                                                            \
  if (yydebug)                                                  \
    yy_stack_print ((Bottom), (Top));                           \
} while (0)


/*------------------------------------------------.
| Report that the YYRULE is going to be reduced.  |
`------------------------------------------------*/

static void
yy_reduce_print (yy_state_t *yyssp, YYSTYPE *yyvsp,
                 int yyrule)
{
  int yylno = yyrline[yyrule];
  int yynrhs = yyr2[yyrule];
  int yyi;
  YYFPRINTF (stderr, "Reducing stack by rule %d (line %d):\n",
             yyrule - 1, yylno);
  /* The symbols being reduced.  */
  for (yyi = 0; yyi < yynrhs; yyi++)
    {
      YYFPRINTF (stderr, "   $%d = ", yyi + 1);
      yy_symbol_print (stderr,
                       YY_ACCESSING_SYMBOL (+yyssp[yyi + 1 - yynrhs]),
                       &yyvsp[(yyi + 1) - (yynrhs)]);
      YYFPRINTF (stderr, "\n");
    }
}

# define YY_REDUCE_PRINT(Rule)          \
do {                                    \
  if (yydebug)                          \
    yy_reduce_print (yyssp, yyvsp, Rule); \
} while (0)

/* Nonzero means print parse trace.  It is left uninitialized so that
   multiple parsers can coexist.  */
int yydebug;
#else /* !YYDEBUG */
# define YYDPRINTF(Args) ((void) 0)
# define YY_SYMBOL_PRINT(Title, Kind, Value, Location)
# define YY_STACK_PRINT(Bottom, Top)
# define YY_REDUCE_PRINT(Rule)
#endif /* !YYDEBUG */


/* YYINITDEPTH -- initial size of the parser's stacks.  */
#ifndef YYINITDEPTH
# define YYINITDEPTH 200
#endif

/* YYMAXDEPTH -- maximum size the stacks can grow to (effective only
   if the built-in stack extension method is used).

   Do not make this value too large; the results are undefined if
   YYSTACK_ALLOC_MAXIMUM < YYSTACK_BYTES (YYMAXDEPTH)
   evaluated with infinite-precision integer arithmetic.  */

#ifndef YYMAXDEPTH
# define YYMAXDEPTH 10000
#endif






/*-----------------------------------------------.
| Release the memory associated to this symbol.  |
`-----------------------------------------------*/

static void
yydestruct (const char *yymsg,
            yysymbol_kind_t yykind, YYSTYPE *yyvaluep)
{
  YY_USE (yyvaluep);
  if (!yymsg)
    yymsg = "Deleting";
  YY_SYMBOL_PRINT (yymsg, yykind, yyvaluep, yylocationp);

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  switch (yykind)
    {
    case YYSYMBOL_IDENTIFIER: /* IDENTIFIER  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2208 "parser/parser.tab.c"
        break;

    case YYSYMBOL_NUMERIC: /* NUMERIC  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2214 "parser/parser.tab.c"
        break;

    case YYSYMBOL_ALPHANUMERIC: /* ALPHANUMERIC  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2220 "parser/parser.tab.c"
        break;

    case YYSYMBOL_PIC_STRING: /* PIC_STRING  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2226 "parser/parser.tab.c"
        break;

    case YYSYMBOL_PARAGRAPH_NAME: /* PARAGRAPH_NAME  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2232 "parser/parser.tab.c"
        break;

    case YYSYMBOL_para_ref: /* para_ref  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2238 "parser/parser.tab.c"
        break;

    case YYSYMBOL_assign_target: /* assign_target  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2244 "parser/parser.tab.c"
        break;

    case YYSYMBOL_literal_val: /* literal_val  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2250 "parser/parser.tab.c"
        break;

    case YYSYMBOL_data_name_opt: /* data_name_opt  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2256 "parser/parser.tab.c"
        break;

    case YYSYMBOL_data_level: /* data_level  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2262 "parser/parser.tab.c"
        break;

    case YYSYMBOL_picture: /* picture  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2268 "parser/parser.tab.c"
        break;

    case YYSYMBOL_read_head: /* read_head  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2274 "parser/parser.tab.c"
        break;

    case YYSYMBOL_read_modifiers: /* read_modifiers  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2280 "parser/parser.tab.c"
        break;

    case YYSYMBOL_perform_until_head: /* perform_until_head  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2286 "parser/parser.tab.c"
        break;

    case YYSYMBOL_perform_para_varying_head: /* perform_para_varying_head  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2292 "parser/parser.tab.c"
        break;

    case YYSYMBOL_func_expr: /* func_expr  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2298 "parser/parser.tab.c"
        break;

    case YYSYMBOL_func_name: /* func_name  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2304 "parser/parser.tab.c"
        break;

    case YYSYMBOL_func_args: /* func_args  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2310 "parser/parser.tab.c"
        break;

    case YYSYMBOL_value: /* value  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2316 "parser/parser.tab.c"
        break;

    case YYSYMBOL_cond_val: /* cond_val  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2322 "parser/parser.tab.c"
        break;

    case YYSYMBOL_display_arguments: /* display_arguments  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2328 "parser/parser.tab.c"
        break;

    case YYSYMBOL_display_argument: /* display_argument  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2334 "parser/parser.tab.c"
        break;

    case YYSYMBOL_identifier_list: /* identifier_list  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2340 "parser/parser.tab.c"
        break;

    case YYSYMBOL_accept_from_fmt: /* accept_from_fmt  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2346 "parser/parser.tab.c"
        break;

    case YYSYMBOL_value_list: /* value_list  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2352 "parser/parser.tab.c"
        break;

    case YYSYMBOL_subscript: /* subscript  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2358 "parser/parser.tab.c"
        break;

    case YYSYMBOL_identifier_reference: /* identifier_reference  */
#line 176 "parser/parser.y"
            { free(((*yyvaluep).sval)); }
#line 2364 "parser/parser.tab.c"
        break;

      default:
        break;
    }
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}


/* Lookahead token kind.  */
int yychar;

/* The semantic value of the lookahead symbol.  */
YYSTYPE yylval;
/* Number of syntax errors so far.  */
int yynerrs;




/*----------.
| yyparse.  |
`----------*/

int
yyparse (void)
{
    yy_state_fast_t yystate = 0;
    /* Number of tokens to shift before error messages enabled.  */
    int yyerrstatus = 0;

    /* Refer to the stacks through separate pointers, to allow yyoverflow
       to reallocate them elsewhere.  */

    /* Their size.  */
    YYPTRDIFF_T yystacksize = YYINITDEPTH;

    /* The state stack: array, bottom, top.  */
    yy_state_t yyssa[YYINITDEPTH];
    yy_state_t *yyss = yyssa;
    yy_state_t *yyssp = yyss;

    /* The semantic value stack: array, bottom, top.  */
    YYSTYPE yyvsa[YYINITDEPTH];
    YYSTYPE *yyvs = yyvsa;
    YYSTYPE *yyvsp = yyvs;

  int yyn;
  /* The return value of yyparse.  */
  int yyresult;
  /* Lookahead symbol kind.  */
  yysymbol_kind_t yytoken = YYSYMBOL_YYEMPTY;
  /* The variables used to return semantic value and location from the
     action routines.  */
  YYSTYPE yyval;



#define YYPOPSTACK(N)   (yyvsp -= (N), yyssp -= (N))

  /* The number of symbols on the RHS of the reduced rule.
     Keep to zero when no symbol should be popped.  */
  int yylen = 0;

  YYDPRINTF ((stderr, "Starting parse\n"));

  yychar = YYEMPTY; /* Cause a token to be read.  */

  goto yysetstate;


/*------------------------------------------------------------.
| yynewstate -- push a new state, which is found in yystate.  |
`------------------------------------------------------------*/
yynewstate:
  /* In all cases, when you get here, the value and location stacks
     have just been pushed.  So pushing a state here evens the stacks.  */
  yyssp++;


/*--------------------------------------------------------------------.
| yysetstate -- set current state (the top of the stack) to yystate.  |
`--------------------------------------------------------------------*/
yysetstate:
  YYDPRINTF ((stderr, "Entering state %d\n", yystate));
  YY_ASSERT (0 <= yystate && yystate < YYNSTATES);
  YY_IGNORE_USELESS_CAST_BEGIN
  *yyssp = YY_CAST (yy_state_t, yystate);
  YY_IGNORE_USELESS_CAST_END
  YY_STACK_PRINT (yyss, yyssp);

  if (yyss + yystacksize - 1 <= yyssp)
#if !defined yyoverflow && !defined YYSTACK_RELOCATE
    YYNOMEM;
#else
    {
      /* Get the current used size of the three stacks, in elements.  */
      YYPTRDIFF_T yysize = yyssp - yyss + 1;

# if defined yyoverflow
      {
        /* Give user a chance to reallocate the stack.  Use copies of
           these so that the &'s don't force the real ones into
           memory.  */
        yy_state_t *yyss1 = yyss;
        YYSTYPE *yyvs1 = yyvs;

        /* Each stack pointer address is followed by the size of the
           data in use in that stack, in bytes.  This used to be a
           conditional around just the two extra args, but that might
           be undefined if yyoverflow is a macro.  */
        yyoverflow (YY_("memory exhausted"),
                    &yyss1, yysize * YYSIZEOF (*yyssp),
                    &yyvs1, yysize * YYSIZEOF (*yyvsp),
                    &yystacksize);
        yyss = yyss1;
        yyvs = yyvs1;
      }
# else /* defined YYSTACK_RELOCATE */
      /* Extend the stack our own way.  */
      if (YYMAXDEPTH <= yystacksize)
        YYNOMEM;
      yystacksize *= 2;
      if (YYMAXDEPTH < yystacksize)
        yystacksize = YYMAXDEPTH;

      {
        yy_state_t *yyss1 = yyss;
        union yyalloc *yyptr =
          YY_CAST (union yyalloc *,
                   YYSTACK_ALLOC (YY_CAST (YYSIZE_T, YYSTACK_BYTES (yystacksize))));
        if (! yyptr)
          YYNOMEM;
        YYSTACK_RELOCATE (yyss_alloc, yyss);
        YYSTACK_RELOCATE (yyvs_alloc, yyvs);
#  undef YYSTACK_RELOCATE
        if (yyss1 != yyssa)
          YYSTACK_FREE (yyss1);
      }
# endif

      yyssp = yyss + yysize - 1;
      yyvsp = yyvs + yysize - 1;

      YY_IGNORE_USELESS_CAST_BEGIN
      YYDPRINTF ((stderr, "Stack size increased to %ld\n",
                  YY_CAST (long, yystacksize)));
      YY_IGNORE_USELESS_CAST_END

      if (yyss + yystacksize - 1 <= yyssp)
        YYABORT;
    }
#endif /* !defined yyoverflow && !defined YYSTACK_RELOCATE */


  if (yystate == YYFINAL)
    YYACCEPT;

  goto yybackup;


/*-----------.
| yybackup.  |
`-----------*/
yybackup:
  /* Do appropriate processing given the current state.  Read a
     lookahead token if we need one and don't already have one.  */

  /* First try to decide what to do without reference to lookahead token.  */
  yyn = yypact[yystate];
  if (yypact_value_is_default (yyn))
    goto yydefault;

  /* Not known => get a lookahead token if don't already have one.  */

  /* YYCHAR is either empty, or end-of-input, or a valid lookahead.  */
  if (yychar == YYEMPTY)
    {
      YYDPRINTF ((stderr, "Reading a token\n"));
      yychar = yylex ();
    }

  if (yychar <= YYEOF)
    {
      yychar = YYEOF;
      yytoken = YYSYMBOL_YYEOF;
      YYDPRINTF ((stderr, "Now at end of input.\n"));
    }
  else if (yychar == YYerror)
    {
      /* The scanner already issued an error message, process directly
         to error recovery.  But do not keep the error token as
         lookahead, it is too special and may lead us to an endless
         loop in error recovery. */
      yychar = YYUNDEF;
      yytoken = YYSYMBOL_YYerror;
      goto yyerrlab1;
    }
  else
    {
      yytoken = YYTRANSLATE (yychar);
      YY_SYMBOL_PRINT ("Next token is", yytoken, &yylval, &yylloc);
    }

  /* If the proper action on seeing token YYTOKEN is to reduce or to
     detect an error, take that action.  */
  yyn += yytoken;
  if (yyn < 0 || YYLAST < yyn || yycheck[yyn] != yytoken)
    goto yydefault;
  yyn = yytable[yyn];
  if (yyn <= 0)
    {
      if (yytable_value_is_error (yyn))
        goto yyerrlab;
      yyn = -yyn;
      goto yyreduce;
    }

  /* Count tokens shifted since error; after three, turn off error
     status.  */
  if (yyerrstatus)
    yyerrstatus--;

  /* Shift the lookahead token.  */
  YY_SYMBOL_PRINT ("Shifting", yytoken, &yylval, &yylloc);
  yystate = yyn;
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END

  /* Discard the shifted token.  */
  yychar = YYEMPTY;
  goto yynewstate;


/*-----------------------------------------------------------.
| yydefault -- do the default action for the current state.  |
`-----------------------------------------------------------*/
yydefault:
  yyn = yydefact[yystate];
  if (yyn == 0)
    goto yyerrlab;
  goto yyreduce;


/*-----------------------------.
| yyreduce -- do a reduction.  |
`-----------------------------*/
yyreduce:
  /* yyn is the number of a rule to reduce with.  */
  yylen = yyr2[yyn];

  /* If YYLEN is nonzero, implement the default value of the action:
     '$$ = $1'.

     Otherwise, the following line sets YYVAL to garbage.
     This behavior is undocumented and Bison
     users should not rely upon it.  Assigning to YYVAL
     unconditionally makes the parser a bit smaller, and it avoids a
     GCC warning that YYVAL may be used uninitialized.  */
  yyval = yyvsp[1-yylen];


  YY_REDUCE_PRINT (yyn);
  switch (yyn)
    {
  case 3: /* end_program: END PROGRAM IDENTIFIER DOT  */
#line 185 "parser/parser.y"
                               { free((yyvsp[-1].sval)); }
#line 2634 "parser/parser.tab.c"
    break;

  case 13: /* identification_division: IDENTIFICATION DIVISION DOT PROGRAM_ID DOT IDENTIFIER DOT  */
#line 202 "parser/parser.y"
                                  { free((yyvsp[-1].sval)); }
#line 2640 "parser/parser.tab.c"
    break;

  case 14: /* identification_division: IDENTIFICATION DIVISION DOT PROGRAM_ID DOT ALPHANUMERIC DOT  */
#line 204 "parser/parser.y"
                                    { free((yyvsp[-1].sval)); }
#line 2646 "parser/parser.tab.c"
    break;

  case 22: /* configuration_paragraphs: configuration_paragraphs SOURCE_COMPUTER DOT IDENTIFIER DOT  */
#line 226 "parser/parser.y"
                                                                { free((yyvsp[-1].sval)); }
#line 2652 "parser/parser.tab.c"
    break;

  case 23: /* configuration_paragraphs: configuration_paragraphs OBJECT_COMPUTER DOT IDENTIFIER DOT  */
#line 227 "parser/parser.y"
                                                                { free((yyvsp[-1].sval)); }
#line 2658 "parser/parser.tab.c"
    break;

  case 28: /* special_names_clause: DECIMAL_POINT IS COMMA  */
#line 241 "parser/parser.y"
                           { cg_set_decimal_comma(); }
#line 2664 "parser/parser.tab.c"
    break;

  case 29: /* special_names_clause: DECIMAL_POINT COMMA  */
#line 242 "parser/parser.y"
                        { cg_set_decimal_comma(); }
#line 2670 "parser/parser.tab.c"
    break;

  case 30: /* special_names_clause: CRT STATUS IS IDENTIFIER  */
#line 243 "parser/parser.y"
                             { free((yyvsp[0].sval)); }
#line 2676 "parser/parser.tab.c"
    break;

  case 31: /* special_names_clause: CRT STATUS IDENTIFIER  */
#line 244 "parser/parser.y"
                          { free((yyvsp[0].sval)); }
#line 2682 "parser/parser.tab.c"
    break;

  case 32: /* special_names_clause: CURSOR IS IDENTIFIER  */
#line 245 "parser/parser.y"
                         { free((yyvsp[0].sval)); }
#line 2688 "parser/parser.tab.c"
    break;

  case 33: /* special_names_clause: CURSOR IDENTIFIER  */
#line 246 "parser/parser.y"
                      { free((yyvsp[0].sval)); }
#line 2694 "parser/parser.tab.c"
    break;

  case 34: /* para_ref: PARAGRAPH_NAME  */
#line 250 "parser/parser.y"
                   { (yyval.sval) = (yyvsp[0].sval); }
#line 2700 "parser/parser.tab.c"
    break;

  case 35: /* para_ref: IDENTIFIER  */
#line 251 "parser/parser.y"
               { (yyval.sval) = (yyvsp[0].sval); }
#line 2706 "parser/parser.tab.c"
    break;

  case 36: /* alter_statement: ALTER para_ref TO PROCEED TO para_ref  */
#line 256 "parser/parser.y"
    {
        sem_register_paragraph_call((yyvsp[-4].sval));
        sem_register_paragraph_call((yyvsp[0].sval));
        cg_alter((yyvsp[-4].sval), (yyvsp[0].sval));
        free((yyvsp[-4].sval)); free((yyvsp[0].sval));
    }
#line 2717 "parser/parser.tab.c"
    break;

  case 37: /* alter_statement: ALTER para_ref TO para_ref  */
#line 263 "parser/parser.y"
    {
        sem_register_paragraph_call((yyvsp[-2].sval));
        sem_register_paragraph_call((yyvsp[0].sval));
        cg_alter((yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 2728 "parser/parser.tab.c"
    break;

  case 38: /* unstring_delim: value  */
#line 272 "parser/parser.y"
          { sem_check_var_exists((yyvsp[0].sval)); cg_unstring_delim((yyvsp[0].sval), false); free((yyvsp[0].sval)); }
#line 2734 "parser/parser.tab.c"
    break;

  case 39: /* unstring_delim: ALL value  */
#line 273 "parser/parser.y"
              { sem_check_var_exists((yyvsp[0].sval)); cg_unstring_delim((yyvsp[0].sval), true); free((yyvsp[0].sval)); }
#line 2740 "parser/parser.tab.c"
    break;

  case 44: /* $@1: %empty  */
#line 287 "parser/parser.y"
                   { sem_check_var_exists((yyvsp[0].sval)); cg_unstring_begin((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2746 "parser/parser.tab.c"
    break;

  case 45: /* $@2: %empty  */
#line 289 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[0].sval));
        cg_unstring_into((yyvsp[0].sval));
        free((yyvsp[0].sval));
    }
#line 2756 "parser/parser.tab.c"
    break;

  case 53: /* select_clause: SELECT IDENTIFIER ASSIGN TO assign_target select_options DOT  */
#line 318 "parser/parser.y"
    {
        sem_declare_file((yyvsp[-5].sval));
        cg_declare_file((yyvsp[-5].sval), (yyvsp[-2].sval), sel_org, sel_status);
        free((yyvsp[-5].sval));
        free((yyvsp[-2].sval));
        free(sel_status);
        sel_status = NULL;
        sel_org = CG_ORG_SEQUENTIAL;
    }
#line 2770 "parser/parser.tab.c"
    break;

  case 54: /* assign_target: IDENTIFIER  */
#line 330 "parser/parser.y"
               { (yyval.sval) = (yyvsp[0].sval); }
#line 2776 "parser/parser.tab.c"
    break;

  case 55: /* assign_target: ALPHANUMERIC  */
#line 331 "parser/parser.y"
                 { (yyval.sval) = (yyvsp[0].sval); }
#line 2782 "parser/parser.tab.c"
    break;

  case 57: /* select_options: select_options ORGANIZATION INDEXED  */
#line 336 "parser/parser.y"
                                        { sel_org = CG_ORG_INDEXED; }
#line 2788 "parser/parser.tab.c"
    break;

  case 58: /* select_options: select_options ORGANIZATION IS INDEXED  */
#line 337 "parser/parser.y"
                                           { sel_org = CG_ORG_INDEXED; }
#line 2794 "parser/parser.tab.c"
    break;

  case 59: /* select_options: select_options ORGANIZATION SEQUENTIAL  */
#line 338 "parser/parser.y"
                                           { sel_org = CG_ORG_SEQUENTIAL; }
#line 2800 "parser/parser.tab.c"
    break;

  case 60: /* select_options: select_options ORGANIZATION IS SEQUENTIAL  */
#line 339 "parser/parser.y"
                                              { sel_org = CG_ORG_SEQUENTIAL; }
#line 2806 "parser/parser.tab.c"
    break;

  case 61: /* select_options: select_options ORGANIZATION LINE SEQUENTIAL  */
#line 340 "parser/parser.y"
                                                { sel_org = CG_ORG_LINE; }
#line 2812 "parser/parser.tab.c"
    break;

  case 62: /* select_options: select_options ORGANIZATION IS LINE SEQUENTIAL  */
#line 341 "parser/parser.y"
                                                   { sel_org = CG_ORG_LINE; }
#line 2818 "parser/parser.tab.c"
    break;

  case 67: /* select_options: select_options RECORD KEY IDENTIFIER  */
#line 346 "parser/parser.y"
                                         { free((yyvsp[0].sval)); }
#line 2824 "parser/parser.tab.c"
    break;

  case 68: /* select_options: select_options RECORD KEY IS IDENTIFIER  */
#line 347 "parser/parser.y"
                                            { free((yyvsp[0].sval)); }
#line 2830 "parser/parser.tab.c"
    break;

  case 69: /* select_options: select_options ALTERNATE RECORD KEY IDENTIFIER  */
#line 348 "parser/parser.y"
                                                   { free((yyvsp[0].sval)); }
#line 2836 "parser/parser.tab.c"
    break;

  case 70: /* select_options: select_options ALTERNATE RECORD KEY IS IDENTIFIER  */
#line 349 "parser/parser.y"
                                                      { free((yyvsp[0].sval)); }
#line 2842 "parser/parser.tab.c"
    break;

  case 71: /* select_options: select_options FILE_TOKEN STATUS IDENTIFIER  */
#line 350 "parser/parser.y"
                                                { free(sel_status); sel_status = (yyvsp[0].sval); }
#line 2848 "parser/parser.tab.c"
    break;

  case 72: /* select_options: select_options FILE_TOKEN STATUS IS IDENTIFIER  */
#line 351 "parser/parser.y"
                                                   { free(sel_status); sel_status = (yyvsp[0].sval); }
#line 2854 "parser/parser.tab.c"
    break;

  case 73: /* select_options: select_options ALTERNATE RECORD KEY IDENTIFIER WITH DUPLICATES  */
#line 352 "parser/parser.y"
                                                                   { free((yyvsp[-2].sval)); }
#line 2860 "parser/parser.tab.c"
    break;

  case 74: /* select_options: select_options ALTERNATE RECORD KEY IS IDENTIFIER WITH DUPLICATES  */
#line 353 "parser/parser.y"
                                                                      { free((yyvsp[-2].sval)); }
#line 2866 "parser/parser.tab.c"
    break;

  case 76: /* fd_clauses: fd_clauses BLOCK CONTAINS NUMERIC RECORDS  */
#line 358 "parser/parser.y"
                                              { free((yyvsp[-1].sval)); }
#line 2872 "parser/parser.tab.c"
    break;

  case 77: /* fd_clauses: fd_clauses RECORD CONTAINS NUMERIC CHARACTERS  */
#line 359 "parser/parser.y"
                                                  { free((yyvsp[-1].sval)); }
#line 2878 "parser/parser.tab.c"
    break;

  case 78: /* fd_clauses: fd_clauses DATA RECORD IS IDENTIFIER  */
#line 360 "parser/parser.y"
                                         { free((yyvsp[0].sval)); }
#line 2884 "parser/parser.tab.c"
    break;

  case 79: /* fd_clauses: fd_clauses DATA RECORD IDENTIFIER  */
#line 361 "parser/parser.y"
                                      { free((yyvsp[0].sval)); }
#line 2890 "parser/parser.tab.c"
    break;

  case 80: /* open_statement: OPEN open_items  */
#line 365 "parser/parser.y"
                    { cg_open_end(); }
#line 2896 "parser/parser.tab.c"
    break;

  case 83: /* literal_val: NUMERIC  */
#line 374 "parser/parser.y"
            { (yyval.sval) = (yyvsp[0].sval); }
#line 2902 "parser/parser.tab.c"
    break;

  case 84: /* literal_val: ALPHANUMERIC  */
#line 375 "parser/parser.y"
                 { (yyval.sval) = (yyvsp[0].sval); }
#line 2908 "parser/parser.tab.c"
    break;

  case 85: /* literal_val: ZERO  */
#line 376 "parser/parser.y"
         { (yyval.sval) = strdup("ZERO"); }
#line 2914 "parser/parser.tab.c"
    break;

  case 86: /* literal_val: ZEROS  */
#line 377 "parser/parser.y"
          { (yyval.sval) = strdup("ZEROS"); }
#line 2920 "parser/parser.tab.c"
    break;

  case 87: /* literal_val: ZEROES  */
#line 378 "parser/parser.y"
           { (yyval.sval) = strdup("ZEROES"); }
#line 2926 "parser/parser.tab.c"
    break;

  case 88: /* literal_val: SPACE  */
#line 379 "parser/parser.y"
          { (yyval.sval) = strdup("SPACE"); }
#line 2932 "parser/parser.tab.c"
    break;

  case 89: /* literal_val: SPACES  */
#line 380 "parser/parser.y"
           { (yyval.sval) = strdup("SPACES"); }
#line 2938 "parser/parser.tab.c"
    break;

  case 90: /* literal_val: TRUE_KW  */
#line 381 "parser/parser.y"
            { (yyval.sval) = strdup("TRUE"); }
#line 2944 "parser/parser.tab.c"
    break;

  case 91: /* literal_val: FALSE_KW  */
#line 382 "parser/parser.y"
             { (yyval.sval) = strdup("FALSE"); }
#line 2950 "parser/parser.tab.c"
    break;

  case 96: /* open_output_files: IDENTIFIER  */
#line 393 "parser/parser.y"
               { sem_check_file_exists((yyvsp[0].sval)); cg_open("OUTPUT", (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2956 "parser/parser.tab.c"
    break;

  case 97: /* open_output_files: open_output_files IDENTIFIER  */
#line 394 "parser/parser.y"
                                 { sem_check_file_exists((yyvsp[0].sval)); cg_open("OUTPUT", (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2962 "parser/parser.tab.c"
    break;

  case 98: /* open_input_files: IDENTIFIER  */
#line 398 "parser/parser.y"
               { sem_check_file_exists((yyvsp[0].sval)); cg_open("INPUT", (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2968 "parser/parser.tab.c"
    break;

  case 99: /* open_input_files: open_input_files IDENTIFIER  */
#line 399 "parser/parser.y"
                                { sem_check_file_exists((yyvsp[0].sval)); cg_open("INPUT", (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2974 "parser/parser.tab.c"
    break;

  case 100: /* open_extend_files: IDENTIFIER  */
#line 403 "parser/parser.y"
               { sem_check_file_exists((yyvsp[0].sval)); cg_open("EXTEND", (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2980 "parser/parser.tab.c"
    break;

  case 101: /* open_extend_files: open_extend_files IDENTIFIER  */
#line 404 "parser/parser.y"
                                 { sem_check_file_exists((yyvsp[0].sval)); cg_open("EXTEND", (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2986 "parser/parser.tab.c"
    break;

  case 102: /* open_io_files: IDENTIFIER  */
#line 408 "parser/parser.y"
               { sem_check_file_exists((yyvsp[0].sval)); cg_open("IO", (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2992 "parser/parser.tab.c"
    break;

  case 103: /* open_io_files: open_io_files IDENTIFIER  */
#line 409 "parser/parser.y"
                             { sem_check_file_exists((yyvsp[0].sval)); cg_open("IO", (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 2998 "parser/parser.tab.c"
    break;

  case 114: /* screen_entry: data_level screen_clauses DOT  */
#line 436 "parser/parser.y"
                                  { scr_entry_end(atoi((yyvsp[-2].sval)), NULL); free((yyvsp[-2].sval)); }
#line 3004 "parser/parser.tab.c"
    break;

  case 115: /* screen_entry: data_level IDENTIFIER screen_clauses DOT  */
#line 437 "parser/parser.y"
                                             { scr_entry_end(atoi((yyvsp[-3].sval)), (yyvsp[-2].sval)); free((yyvsp[-3].sval)); }
#line 3010 "parser/parser.tab.c"
    break;

  case 120: /* screen_clause: LINE NUMERIC  */
#line 448 "parser/parser.y"
                 { scr_line = atoi((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3016 "parser/parser.tab.c"
    break;

  case 121: /* screen_clause: COLUMN NUMERIC  */
#line 449 "parser/parser.y"
                   { free((yyvsp[0].sval)); }
#line 3022 "parser/parser.tab.c"
    break;

  case 122: /* screen_clause: picture  */
#line 450 "parser/parser.y"
            { free((yyvsp[0].sval)); }
#line 3028 "parser/parser.tab.c"
    break;

  case 123: /* screen_clause: VALUE literal_val  */
#line 451 "parser/parser.y"
                      { scr_set(&scr_value, (yyvsp[0].sval)); }
#line 3034 "parser/parser.tab.c"
    break;

  case 124: /* screen_clause: VALUE IS literal_val  */
#line 452 "parser/parser.y"
                         { scr_set(&scr_value, (yyvsp[0].sval)); }
#line 3040 "parser/parser.tab.c"
    break;

  case 125: /* screen_clause: FROM identifier_reference  */
#line 453 "parser/parser.y"
                              { sem_check_var_exists((yyvsp[0].sval)); scr_set(&scr_from, (yyvsp[0].sval)); }
#line 3046 "parser/parser.tab.c"
    break;

  case 126: /* screen_clause: TO identifier_reference  */
#line 454 "parser/parser.y"
                            { sem_check_var_exists((yyvsp[0].sval)); scr_set(&scr_to, (yyvsp[0].sval)); }
#line 3052 "parser/parser.tab.c"
    break;

  case 127: /* screen_clause: USING identifier_reference  */
#line 456 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[0].sval));
        scr_set(&scr_from, strdup((yyvsp[0].sval)));
        scr_set(&scr_to, (yyvsp[0].sval));
    }
#line 3062 "parser/parser.tab.c"
    break;

  case 128: /* $@3: %empty  */
#line 464 "parser/parser.y"
                           { cg_section(CG_SEC_FILE); }
#line 3068 "parser/parser.tab.c"
    break;

  case 132: /* $@4: %empty  */
#line 473 "parser/parser.y"
                  { sem_check_file_exists((yyvsp[0].sval)); cg_fd_begin((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3074 "parser/parser.tab.c"
    break;

  case 133: /* file_description: FD IDENTIFIER $@4 fd_clauses DOT data_declarations  */
#line 474 "parser/parser.y"
                                     { cg_fd_end(); }
#line 3080 "parser/parser.tab.c"
    break;

  case 134: /* $@5: %empty  */
#line 475 "parser/parser.y"
                  { sem_check_file_exists((yyvsp[0].sval)); cg_fd_begin((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3086 "parser/parser.tab.c"
    break;

  case 135: /* file_description: SD IDENTIFIER $@5 fd_clauses DOT data_declarations  */
#line 476 "parser/parser.y"
                                     { cg_fd_end(); }
#line 3092 "parser/parser.tab.c"
    break;

  case 136: /* sort_dir: ASCENDING  */
#line 480 "parser/parser.y"
              { sort_desc = false; }
#line 3098 "parser/parser.tab.c"
    break;

  case 137: /* sort_dir: DESCENDING  */
#line 481 "parser/parser.y"
               { sort_desc = true; }
#line 3104 "parser/parser.tab.c"
    break;

  case 145: /* sort_key_list: identifier_reference  */
#line 504 "parser/parser.y"
                         { sem_check_var_exists((yyvsp[0].sval)); cg_sort_key((yyvsp[0].sval), sort_desc); free((yyvsp[0].sval)); }
#line 3110 "parser/parser.tab.c"
    break;

  case 146: /* sort_key_list: sort_key_list identifier_reference  */
#line 505 "parser/parser.y"
                                       { sem_check_var_exists((yyvsp[0].sval)); cg_sort_key((yyvsp[0].sval), sort_desc); free((yyvsp[0].sval)); }
#line 3116 "parser/parser.tab.c"
    break;

  case 147: /* $@6: %empty  */
#line 509 "parser/parser.y"
                    { sem_check_file_exists((yyvsp[0].sval)); cg_sort_begin((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3122 "parser/parser.tab.c"
    break;

  case 148: /* sort_statement: SORT IDENTIFIER $@6 sort_key_clauses USING IDENTIFIER GIVING IDENTIFIER  */
#line 511 "parser/parser.y"
    {
        sem_check_file_exists((yyvsp[-2].sval));
        sem_check_file_exists((yyvsp[0].sval));
        cg_sort_end((yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 3133 "parser/parser.tab.c"
    break;

  case 149: /* $@7: %empty  */
#line 520 "parser/parser.y"
                                { cg_section(CG_SEC_WORKING); }
#line 3139 "parser/parser.tab.c"
    break;

  case 151: /* $@8: %empty  */
#line 524 "parser/parser.y"
                              { cg_section(CG_SEC_LOCAL); }
#line 3145 "parser/parser.tab.c"
    break;

  case 153: /* $@9: %empty  */
#line 528 "parser/parser.y"
                        { cg_section(CG_SEC_LINKAGE); }
#line 3151 "parser/parser.tab.c"
    break;

  case 158: /* copy_statement: COPY IDENTIFIER DOT  */
#line 538 "parser/parser.y"
                        { sem_register_copybook((yyvsp[-1].sval)); free((yyvsp[-1].sval)); }
#line 3157 "parser/parser.tab.c"
    break;

  case 159: /* data_declaration: data_level data_name_opt data_clauses DOT  */
#line 542 "parser/parser.y"
                                              { dd_finish((yyvsp[-3].sval), (yyvsp[-2].sval)); }
#line 3163 "parser/parser.tab.c"
    break;

  case 160: /* data_name_opt: %empty  */
#line 546 "parser/parser.y"
           { (yyval.sval) = NULL; }
#line 3169 "parser/parser.tab.c"
    break;

  case 161: /* data_name_opt: IDENTIFIER  */
#line 547 "parser/parser.y"
               { (yyval.sval) = (yyvsp[0].sval); }
#line 3175 "parser/parser.tab.c"
    break;

  case 164: /* data_clause: REDEFINES IDENTIFIER  */
#line 556 "parser/parser.y"
                         { free(dd.redefines); dd.redefines = (yyvsp[0].sval); }
#line 3181 "parser/parser.tab.c"
    break;

  case 165: /* data_clause: picture  */
#line 557 "parser/parser.y"
            { free(dd.pic); dd.pic = (yyvsp[0].sval); }
#line 3187 "parser/parser.tab.c"
    break;

  case 166: /* data_clause: COMP  */
#line 558 "parser/parser.y"
         { dd.usage = 1; }
#line 3193 "parser/parser.tab.c"
    break;

  case 167: /* data_clause: USAGE COMP  */
#line 559 "parser/parser.y"
               { dd.usage = 1; }
#line 3199 "parser/parser.tab.c"
    break;

  case 168: /* data_clause: USAGE IS COMP  */
#line 560 "parser/parser.y"
                  { dd.usage = 1; }
#line 3205 "parser/parser.tab.c"
    break;

  case 174: /* data_clause: VALUE ALL value  */
#line 566 "parser/parser.y"
                    { dd.value_all = true; dd_add_value((yyvsp[0].sval), NULL); }
#line 3211 "parser/parser.tab.c"
    break;

  case 175: /* data_clause: VALUE IS ALL value  */
#line 567 "parser/parser.y"
                       { dd.value_all = true; dd_add_value((yyvsp[0].sval), NULL); }
#line 3217 "parser/parser.tab.c"
    break;

  case 176: /* data_clause: OCCURS NUMERIC TIMES  */
#line 568 "parser/parser.y"
                         { dd.occurs = atoi((yyvsp[-1].sval)); free((yyvsp[-1].sval)); }
#line 3223 "parser/parser.tab.c"
    break;

  case 177: /* data_clause: OCCURS NUMERIC  */
#line 569 "parser/parser.y"
                   { dd.occurs = atoi((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3229 "parser/parser.tab.c"
    break;

  case 178: /* data_clause: ASCENDING KEY opt_is IDENTIFIER  */
#line 570 "parser/parser.y"
                                    { free((yyvsp[0].sval)); }
#line 3235 "parser/parser.tab.c"
    break;

  case 179: /* data_clause: DESCENDING KEY opt_is IDENTIFIER  */
#line 571 "parser/parser.y"
                                     { free((yyvsp[0].sval)); }
#line 3241 "parser/parser.tab.c"
    break;

  case 181: /* data_clause: BLANK WHEN ZERO  */
#line 573 "parser/parser.y"
                    { dd.blank_zero = true; }
#line 3247 "parser/parser.tab.c"
    break;

  case 182: /* index_names: IDENTIFIER  */
#line 578 "parser/parser.y"
    {
        if (dd.index_count < DD_MAX_INDEXES) dd.index_names[dd.index_count++] = (yyvsp[0].sval);
        else free((yyvsp[0].sval));
    }
#line 3256 "parser/parser.tab.c"
    break;

  case 183: /* index_names: index_names IDENTIFIER  */
#line 583 "parser/parser.y"
    {
        if (dd.index_count < DD_MAX_INDEXES) dd.index_names[dd.index_count++] = (yyvsp[0].sval);
        else free((yyvsp[0].sval));
    }
#line 3265 "parser/parser.tab.c"
    break;

  case 187: /* value_entry: value  */
#line 596 "parser/parser.y"
          { dd_add_value((yyvsp[0].sval), NULL); }
#line 3271 "parser/parser.tab.c"
    break;

  case 188: /* value_entry: value THRU value  */
#line 597 "parser/parser.y"
                     { dd_add_value((yyvsp[-2].sval), (yyvsp[0].sval)); }
#line 3277 "parser/parser.tab.c"
    break;

  case 189: /* data_level: NUMERIC  */
#line 601 "parser/parser.y"
            { (yyval.sval) = (yyvsp[0].sval); }
#line 3283 "parser/parser.tab.c"
    break;

  case 190: /* picture: PIC PIC_STRING  */
#line 605 "parser/parser.y"
                   { (yyval.sval) = (yyvsp[0].sval); }
#line 3289 "parser/parser.tab.c"
    break;

  case 191: /* picture: PICTURE PIC_STRING  */
#line 606 "parser/parser.y"
                       { (yyval.sval) = (yyvsp[0].sval); }
#line 3295 "parser/parser.tab.c"
    break;

  case 192: /* expression: value  */
#line 611 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[0].sval));
        cg_expr_push((yyvsp[0].sval));
        free((yyvsp[0].sval));
    }
#line 3305 "parser/parser.tab.c"
    break;

  case 194: /* expression: expression PLUS expression  */
#line 617 "parser/parser.y"
                               { cg_expr_op('+'); }
#line 3311 "parser/parser.tab.c"
    break;

  case 195: /* expression: expression MINUS expression  */
#line 618 "parser/parser.y"
                                { cg_expr_op('-'); }
#line 3317 "parser/parser.tab.c"
    break;

  case 196: /* expression: expression MULTIPLY_OP expression  */
#line 619 "parser/parser.y"
                                      { cg_expr_op('*'); }
#line 3323 "parser/parser.tab.c"
    break;

  case 197: /* expression: expression DIVIDE_OP expression  */
#line 620 "parser/parser.y"
                                    { cg_expr_op('/'); }
#line 3329 "parser/parser.tab.c"
    break;

  case 198: /* expression: expression POWER expression  */
#line 621 "parser/parser.y"
                                { cg_expr_op('^'); }
#line 3335 "parser/parser.tab.c"
    break;

  case 199: /* $@10: %empty  */
#line 625 "parser/parser.y"
                                           { cg_procedure_start(); }
#line 3341 "parser/parser.tab.c"
    break;

  case 202: /* procedure_using: USING identifier_list  */
#line 631 "parser/parser.y"
                          { cg_procedure_using((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3347 "parser/parser.tab.c"
    break;

  case 207: /* paragraph: PARAGRAPH_NAME DOT  */
#line 642 "parser/parser.y"
                       { sem_declare_paragraph((yyvsp[-1].sval)); cg_paragraph((yyvsp[-1].sval), false); free((yyvsp[-1].sval)); }
#line 3353 "parser/parser.tab.c"
    break;

  case 208: /* paragraph: PARAGRAPH_NAME SECTION DOT  */
#line 643 "parser/parser.y"
                               { sem_declare_paragraph((yyvsp[-2].sval)); cg_paragraph((yyvsp[-2].sval), true); free((yyvsp[-2].sval)); }
#line 3359 "parser/parser.tab.c"
    break;

  case 234: /* exit_statement: EXIT_TOKEN  */
#line 675 "parser/parser.y"
               { cg_exit(NULL); }
#line 3365 "parser/parser.tab.c"
    break;

  case 235: /* exit_statement: EXIT_TOKEN PROGRAM  */
#line 676 "parser/parser.y"
                       { cg_exit("PROGRAM"); }
#line 3371 "parser/parser.tab.c"
    break;

  case 236: /* exit_statement: EXIT_TOKEN SECTION  */
#line 677 "parser/parser.y"
                       { cg_exit("SECTION"); }
#line 3377 "parser/parser.tab.c"
    break;

  case 237: /* exit_statement: EXIT_TOKEN PERFORM  */
#line 678 "parser/parser.y"
                       { cg_exit("PERFORM"); }
#line 3383 "parser/parser.tab.c"
    break;

  case 238: /* exit_statement: EXIT_TOKEN IDENTIFIER  */
#line 679 "parser/parser.y"
                          { cg_exit((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3389 "parser/parser.tab.c"
    break;

  case 240: /* goto_statement: GO TO PARAGRAPH_NAME  */
#line 688 "parser/parser.y"
    {
        sem_register_paragraph_call((yyvsp[0].sval));
        cg_goto((yyvsp[0].sval));
        free((yyvsp[0].sval));
    }
#line 3399 "parser/parser.tab.c"
    break;

  case 241: /* initialize_statement: INITIALIZE identifier_list initialize_replacing  */
#line 697 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-1].sval));
        cg_initialize((yyvsp[-1].sval));
        free((yyvsp[-1].sval));
    }
#line 3409 "parser/parser.tab.c"
    break;

  case 246: /* initialize_replacing_item: ALPHANUMERIC_KW BY value  */
#line 715 "parser/parser.y"
                             { free((yyvsp[0].sval)); }
#line 3415 "parser/parser.tab.c"
    break;

  case 247: /* initialize_replacing_item: NUMERIC_KW BY value  */
#line 716 "parser/parser.y"
                        { free((yyvsp[0].sval)); }
#line 3421 "parser/parser.tab.c"
    break;

  case 248: /* call_statement: CALL value call_using  */
#line 720 "parser/parser.y"
                          { cg_call((yyvsp[-1].sval)); free((yyvsp[-1].sval)); }
#line 3427 "parser/parser.tab.c"
    break;

  case 254: /* call_arg: value  */
#line 735 "parser/parser.y"
          { cg_call_arg((yyvsp[0].sval), false); free((yyvsp[0].sval)); }
#line 3433 "parser/parser.tab.c"
    break;

  case 255: /* call_arg: BY IDENTIFIER value  */
#line 736 "parser/parser.y"
                        { cg_call_arg((yyvsp[0].sval), false); free((yyvsp[-1].sval)); free((yyvsp[0].sval)); }
#line 3439 "parser/parser.tab.c"
    break;

  case 256: /* call_arg: BY VALUE value  */
#line 737 "parser/parser.y"
                   { cg_call_arg((yyvsp[0].sval), true); free((yyvsp[0].sval)); }
#line 3445 "parser/parser.tab.c"
    break;

  case 257: /* read_head: READ IDENTIFIER read_modifiers  */
#line 742 "parser/parser.y"
    {
        sem_check_file_exists((yyvsp[-1].sval));
        cg_read((yyvsp[-1].sval), (yyvsp[0].sval));
        free((yyvsp[0].sval));
        (yyval.sval) = (yyvsp[-1].sval);
    }
#line 3456 "parser/parser.tab.c"
    break;

  case 258: /* read_statement: read_head read_at_end_clauses END_READ  */
#line 751 "parser/parser.y"
                                           { free((yyvsp[-2].sval)); }
#line 3462 "parser/parser.tab.c"
    break;

  case 259: /* read_statement: read_head read_at_end_clauses  */
#line 752 "parser/parser.y"
                                  { free((yyvsp[-1].sval)); }
#line 3468 "parser/parser.tab.c"
    break;

  case 260: /* read_statement: read_head END_READ  */
#line 753 "parser/parser.y"
                       { free((yyvsp[-1].sval)); }
#line 3474 "parser/parser.tab.c"
    break;

  case 261: /* read_statement: read_head  */
#line 754 "parser/parser.y"
              { free((yyvsp[0].sval)); }
#line 3480 "parser/parser.tab.c"
    break;

  case 262: /* read_statement: read_head invalid_key_clauses  */
#line 755 "parser/parser.y"
                                  { free((yyvsp[-1].sval)); }
#line 3486 "parser/parser.tab.c"
    break;

  case 263: /* read_statement: read_head invalid_key_clauses END_READ  */
#line 756 "parser/parser.y"
                                           { free((yyvsp[-2].sval)); }
#line 3492 "parser/parser.tab.c"
    break;

  case 267: /* at_end_head: AT END  */
#line 766 "parser/parser.y"
           { cg_exc_begin(false); }
#line 3498 "parser/parser.tab.c"
    break;

  case 268: /* at_end_head: END  */
#line 767 "parser/parser.y"
        { cg_exc_begin(false); }
#line 3504 "parser/parser.tab.c"
    break;

  case 269: /* not_at_end_head: NOT_EXC_AT AT END  */
#line 771 "parser/parser.y"
                      { cg_exc_begin(true); }
#line 3510 "parser/parser.tab.c"
    break;

  case 270: /* not_at_end_head: NOT_EXC_AT END  */
#line 772 "parser/parser.y"
                   { cg_exc_begin(true); }
#line 3516 "parser/parser.tab.c"
    break;

  case 271: /* at_end_clause: at_end_head statement_list  */
#line 776 "parser/parser.y"
                               { cg_exc_end(); }
#line 3522 "parser/parser.tab.c"
    break;

  case 272: /* not_at_end_clause: not_at_end_head statement_list  */
#line 780 "parser/parser.y"
                                   { cg_exc_end(); }
#line 3528 "parser/parser.tab.c"
    break;

  case 273: /* read_modifiers: %empty  */
#line 784 "parser/parser.y"
           { (yyval.sval) = NULL; }
#line 3534 "parser/parser.tab.c"
    break;

  case 274: /* read_modifiers: read_modifiers INTO IDENTIFIER  */
#line 785 "parser/parser.y"
                                   { sem_check_var_exists((yyvsp[0].sval)); free((yyvsp[-2].sval)); (yyval.sval) = (yyvsp[0].sval); }
#line 3540 "parser/parser.tab.c"
    break;

  case 275: /* read_modifiers: read_modifiers RECORD  */
#line 786 "parser/parser.y"
                          { (yyval.sval) = (yyvsp[-1].sval); }
#line 3546 "parser/parser.tab.c"
    break;

  case 276: /* read_modifiers: read_modifiers KEY IDENTIFIER  */
#line 787 "parser/parser.y"
                                  { sem_check_var_exists((yyvsp[0].sval)); free((yyvsp[0].sval)); (yyval.sval) = (yyvsp[-2].sval); }
#line 3552 "parser/parser.tab.c"
    break;

  case 277: /* read_modifiers: read_modifiers KEY IS IDENTIFIER  */
#line 788 "parser/parser.y"
                                     { sem_check_var_exists((yyvsp[0].sval)); free((yyvsp[0].sval)); (yyval.sval) = (yyvsp[-3].sval); }
#line 3558 "parser/parser.tab.c"
    break;

  case 278: /* write_head: WRITE IDENTIFIER  */
#line 792 "parser/parser.y"
                     { sem_check_var_exists((yyvsp[0].sval)); cg_write((yyvsp[0].sval), NULL); free((yyvsp[0].sval)); }
#line 3564 "parser/parser.tab.c"
    break;

  case 279: /* write_head: WRITE IDENTIFIER FROM value  */
#line 794 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-2].sval)); sem_check_var_exists((yyvsp[0].sval));
        cg_write((yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 3574 "parser/parser.tab.c"
    break;

  case 284: /* invalid_head: INVALID KEY  */
#line 809 "parser/parser.y"
                { cg_exc_begin(false); }
#line 3580 "parser/parser.tab.c"
    break;

  case 285: /* invalid_head: INVALID  */
#line 810 "parser/parser.y"
            { cg_exc_begin(false); }
#line 3586 "parser/parser.tab.c"
    break;

  case 286: /* not_invalid_head: NOT_EXC_INVALID INVALID KEY  */
#line 814 "parser/parser.y"
                                { cg_exc_begin(true); }
#line 3592 "parser/parser.tab.c"
    break;

  case 287: /* not_invalid_head: NOT_EXC_INVALID INVALID  */
#line 815 "parser/parser.y"
                            { cg_exc_begin(true); }
#line 3598 "parser/parser.tab.c"
    break;

  case 288: /* invalid_clause: invalid_head statement_list  */
#line 819 "parser/parser.y"
                                { cg_exc_end(); }
#line 3604 "parser/parser.tab.c"
    break;

  case 289: /* not_invalid_clause: not_invalid_head statement_list  */
#line 823 "parser/parser.y"
                                    { cg_exc_end(); }
#line 3610 "parser/parser.tab.c"
    break;

  case 293: /* start_head: START IDENTIFIER start_key  */
#line 833 "parser/parser.y"
                               { sem_check_file_exists((yyvsp[-1].sval)); cg_start((yyvsp[-1].sval)); free((yyvsp[-1].sval)); }
#line 3616 "parser/parser.tab.c"
    break;

  case 297: /* start_key: KEY start_is start_relation start_to value  */
#line 843 "parser/parser.y"
                                               { sem_check_var_exists((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3622 "parser/parser.tab.c"
    break;

  case 305: /* evaluate_head: EVALUATE value  */
#line 863 "parser/parser.y"
                   { sem_check_var_exists((yyvsp[0].sval)); cg_eval_start((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3628 "parser/parser.tab.c"
    break;

  case 306: /* evaluate_statement: evaluate_head when_clauses END_EVALUATE  */
#line 867 "parser/parser.y"
                                            { cg_eval_end(); }
#line 3634 "parser/parser.tab.c"
    break;

  case 311: /* when_head: WHEN value  */
#line 881 "parser/parser.y"
               { cg_eval_when_eq((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3640 "parser/parser.tab.c"
    break;

  case 312: /* when_head: WHEN LESS value  */
#line 882 "parser/parser.y"
                    { cg_eval_when_lt((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3646 "parser/parser.tab.c"
    break;

  case 313: /* when_head: WHEN GREATER value  */
#line 883 "parser/parser.y"
                       { cg_eval_when_gt((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3652 "parser/parser.tab.c"
    break;

  case 314: /* when_head: WHEN IS NOT NUMERIC_KW  */
#line 884 "parser/parser.y"
                           { cg_eval_when_numeric(true); }
#line 3658 "parser/parser.tab.c"
    break;

  case 315: /* when_head: WHEN IS NUMERIC_KW  */
#line 885 "parser/parser.y"
                       { cg_eval_when_numeric(false); }
#line 3664 "parser/parser.tab.c"
    break;

  case 316: /* when_head: WHEN NOT NUMERIC_KW  */
#line 886 "parser/parser.y"
                        { cg_eval_when_numeric(true); }
#line 3670 "parser/parser.tab.c"
    break;

  case 317: /* when_head: WHEN NUMERIC_KW  */
#line 887 "parser/parser.y"
                    { cg_eval_when_numeric(false); }
#line 3676 "parser/parser.tab.c"
    break;

  case 318: /* when_head: WHEN OTHER  */
#line 888 "parser/parser.y"
               { cg_eval_when_other(); }
#line 3682 "parser/parser.tab.c"
    break;

  case 319: /* $@11: %empty  */
#line 892 "parser/parser.y"
               { cg_eval_when_body(); }
#line 3688 "parser/parser.tab.c"
    break;

  case 320: /* when_clause: when_heads $@11 statement_list  */
#line 892 "parser/parser.y"
                                                       { cg_eval_when_end(); }
#line 3694 "parser/parser.tab.c"
    break;

  case 321: /* close_statement: CLOSE identifier_list  */
#line 896 "parser/parser.y"
                          { sem_check_file_exists((yyvsp[0].sval)); cg_close((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3700 "parser/parser.tab.c"
    break;

  case 322: /* $@12: %empty  */
#line 900 "parser/parser.y"
                  { sem_check_var_exists((yyvsp[0].sval)); cg_inspect_begin((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3706 "parser/parser.tab.c"
    break;

  case 323: /* inspect_statement: INSPECT value $@12 inspect_body  */
#line 901 "parser/parser.y"
                 { cg_inspect_end(); }
#line 3712 "parser/parser.tab.c"
    break;

  case 327: /* inspect_body: CONVERTING value TO value insp_delims  */
#line 909 "parser/parser.y"
    {
        cg_inspect_convert((yyvsp[-3].sval), (yyvsp[-1].sval));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 3721 "parser/parser.tab.c"
    break;

  case 328: /* $@13: %empty  */
#line 917 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-1].sval));
        free(insp_counter);
        insp_counter = (yyvsp[-1].sval);
    }
#line 3731 "parser/parser.tab.c"
    break;

  case 332: /* tally_item: CHARACTERS insp_delims  */
#line 931 "parser/parser.y"
                           { cg_inspect_tally(insp_counter, 0, NULL); }
#line 3737 "parser/parser.tab.c"
    break;

  case 333: /* tally_item: ALL value insp_delims  */
#line 932 "parser/parser.y"
                          { cg_inspect_tally(insp_counter, 1, (yyvsp[-1].sval)); free((yyvsp[-1].sval)); }
#line 3743 "parser/parser.tab.c"
    break;

  case 334: /* tally_item: LEADING value insp_delims  */
#line 933 "parser/parser.y"
                              { cg_inspect_tally(insp_counter, 2, (yyvsp[-1].sval)); free((yyvsp[-1].sval)); }
#line 3749 "parser/parser.tab.c"
    break;

  case 337: /* replacing_clause: FIRST value BY value insp_delims  */
#line 942 "parser/parser.y"
                                     { cg_inspect_replace(3, (yyvsp[-3].sval), (yyvsp[-1].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval)); }
#line 3755 "parser/parser.tab.c"
    break;

  case 338: /* replacing_clause: ALL value BY value insp_delims  */
#line 943 "parser/parser.y"
                                   { cg_inspect_replace(1, (yyvsp[-3].sval), (yyvsp[-1].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval)); }
#line 3761 "parser/parser.tab.c"
    break;

  case 339: /* replacing_clause: LEADING value BY value insp_delims  */
#line 944 "parser/parser.y"
                                       { cg_inspect_replace(2, (yyvsp[-3].sval), (yyvsp[-1].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval)); }
#line 3767 "parser/parser.tab.c"
    break;

  case 340: /* replacing_clause: CHARACTERS BY value insp_delims  */
#line 945 "parser/parser.y"
                                    { cg_inspect_replace(0, NULL, (yyvsp[-1].sval)); free((yyvsp[-1].sval)); }
#line 3773 "parser/parser.tab.c"
    break;

  case 344: /* insp_delims: insp_delims BEFORE opt_initial value  */
#line 955 "parser/parser.y"
                                         { cg_inspect_delim(true, (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3779 "parser/parser.tab.c"
    break;

  case 345: /* insp_delims: insp_delims AFTER opt_initial value  */
#line 956 "parser/parser.y"
                                        { cg_inspect_delim(false, (yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 3785 "parser/parser.tab.c"
    break;

  case 346: /* optional_rounded: %empty  */
#line 960 "parser/parser.y"
           { (yyval.ival) = 0; }
#line 3791 "parser/parser.tab.c"
    break;

  case 347: /* optional_rounded: ROUNDED  */
#line 961 "parser/parser.y"
            { (yyval.ival) = 1; }
#line 3797 "parser/parser.tab.c"
    break;

  case 348: /* compute_body: COMPUTE identifier_reference optional_rounded EQUAL expression  */
#line 966 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-3].sval));
        cg_compute_store((yyvsp[-3].sval), (yyvsp[-2].ival));
        free((yyvsp[-3].sval));
    }
#line 3807 "parser/parser.tab.c"
    break;

  case 349: /* compute_statement: compute_body  */
#line 974 "parser/parser.y"
                 { cg_arith_flush(); }
#line 3813 "parser/parser.tab.c"
    break;

  case 351: /* set_statement: SET identifier_reference TO value  */
#line 980 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-2].sval));
        sem_check_var_exists((yyvsp[0].sval));
        cg_set((yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 3824 "parser/parser.tab.c"
    break;

  case 352: /* set_statement: SET identifier_reference IDENTIFIER BY value  */
#line 987 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-3].sval));
        sem_check_var_exists((yyvsp[0].sval));
        cg_set_updown((yyvsp[-3].sval), (yyvsp[0].sval), strcasecmp((yyvsp[-2].sval), "UP") == 0);
        free((yyvsp[-3].sval)); free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 3835 "parser/parser.tab.c"
    break;

  case 355: /* if_head: IF condition optional_then  */
#line 1001 "parser/parser.y"
                               { cg_if_start(); }
#line 3841 "parser/parser.tab.c"
    break;

  case 356: /* else_head: ELSE  */
#line 1005 "parser/parser.y"
         { cg_if_else(); }
#line 3847 "parser/parser.tab.c"
    break;

  case 357: /* if_statement: if_head statement_list  */
#line 1009 "parser/parser.y"
                                                 { cg_if_end(); }
#line 3853 "parser/parser.tab.c"
    break;

  case 358: /* if_statement: if_head statement_list else_head statement_list  */
#line 1010 "parser/parser.y"
                                                    { cg_if_end(); }
#line 3859 "parser/parser.tab.c"
    break;

  case 359: /* if_statement: if_head statement_list END_IF  */
#line 1011 "parser/parser.y"
                                  { cg_if_end(); }
#line 3865 "parser/parser.tab.c"
    break;

  case 360: /* if_statement: if_head statement_list else_head statement_list END_IF  */
#line 1012 "parser/parser.y"
                                                           { cg_if_end(); }
#line 3871 "parser/parser.tab.c"
    break;

  case 363: /* display_at_clause: AT LINE value COLUMN value  */
#line 1021 "parser/parser.y"
                               { free((yyvsp[-2].sval)); free((yyvsp[0].sval)); }
#line 3877 "parser/parser.tab.c"
    break;

  case 364: /* display_at_clause: AT LINE value  */
#line 1022 "parser/parser.y"
                  { free((yyvsp[0].sval)); }
#line 3883 "parser/parser.tab.c"
    break;

  case 365: /* display_at_clause: AT COLUMN value  */
#line 1023 "parser/parser.y"
                    { free((yyvsp[0].sval)); }
#line 3889 "parser/parser.tab.c"
    break;

  case 366: /* display_at_clause: AT value  */
#line 1024 "parser/parser.y"
             { free((yyvsp[0].sval)); }
#line 3895 "parser/parser.tab.c"
    break;

  case 367: /* display_statement: DISPLAY display_arguments  */
#line 1028 "parser/parser.y"
                              { cg_display_newline(); free((yyvsp[0].sval)); }
#line 3901 "parser/parser.tab.c"
    break;

  case 368: /* display_statement: DISPLAY display_arguments WITH NO ADVANCING  */
#line 1029 "parser/parser.y"
                                                { free((yyvsp[-3].sval)); }
#line 3907 "parser/parser.tab.c"
    break;

  case 369: /* display_statement: DISPLAY display_arguments display_at_clause  */
#line 1030 "parser/parser.y"
                                                { cg_display_newline(); free((yyvsp[-1].sval)); }
#line 3913 "parser/parser.tab.c"
    break;

  case 370: /* display_statement: DISPLAY display_arguments display_at_clause WITH NO ADVANCING  */
#line 1031 "parser/parser.y"
                                                                  { free((yyvsp[-4].sval)); }
#line 3919 "parser/parser.tab.c"
    break;

  case 371: /* perform_until_head: PERFORM PARAGRAPH_NAME UNTIL  */
#line 1036 "parser/parser.y"
    {
        sem_register_paragraph_call((yyvsp[-1].sval));
        cg_perform_until_start();
        (yyval.sval) = (yyvsp[-1].sval);
    }
#line 3929 "parser/parser.tab.c"
    break;

  case 372: /* perform_para_varying_head: PERFORM PARAGRAPH_NAME VARYING identifier_reference FROM value BY value UNTIL  */
#line 1045 "parser/parser.y"
    {
        sem_register_paragraph_call((yyvsp[-7].sval));
        sem_check_numeric((yyvsp[-5].sval));
        cg_varying_start((yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval));
        (yyval.sval) = (yyvsp[-7].sval);
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 3941 "parser/parser.tab.c"
    break;

  case 373: /* perform_inline_varying_head: PERFORM VARYING identifier_reference FROM value BY value UNTIL  */
#line 1056 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-5].sval));
        cg_varying_start((yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval));
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 3951 "parser/parser.tab.c"
    break;

  case 374: /* perform_inline_varying_cond: perform_inline_varying_head condition  */
#line 1064 "parser/parser.y"
                                          { cg_varying_cond(); }
#line 3957 "parser/parser.tab.c"
    break;

  case 375: /* perform_inline_until_head: PERFORM UNTIL  */
#line 1068 "parser/parser.y"
                  { cg_perform_until_start(); }
#line 3963 "parser/parser.tab.c"
    break;

  case 376: /* perform_inline_until_cond: perform_inline_until_head condition  */
#line 1072 "parser/parser.y"
                                        { cg_varying_cond(); }
#line 3969 "parser/parser.tab.c"
    break;

  case 377: /* perform_statement: PERFORM PARAGRAPH_NAME  */
#line 1077 "parser/parser.y"
    {
        sem_register_paragraph_call((yyvsp[0].sval));
        cg_perform((yyvsp[0].sval), NULL);
        free((yyvsp[0].sval));
    }
#line 3979 "parser/parser.tab.c"
    break;

  case 378: /* perform_statement: PERFORM PARAGRAPH_NAME THRU para_ref  */
#line 1083 "parser/parser.y"
    {
        sem_register_paragraph_call((yyvsp[-2].sval));
        sem_register_paragraph_call((yyvsp[0].sval));
        cg_perform((yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 3990 "parser/parser.tab.c"
    break;

  case 379: /* perform_statement: perform_until_head condition  */
#line 1090 "parser/parser.y"
    {
        cg_perform_until_end((yyvsp[-1].sval));
        free((yyvsp[-1].sval));
    }
#line 3999 "parser/parser.tab.c"
    break;

  case 380: /* perform_statement: perform_para_varying_head condition  */
#line 1095 "parser/parser.y"
    {
        cg_varying_para_end((yyvsp[-1].sval));
        free((yyvsp[-1].sval));
    }
#line 4008 "parser/parser.tab.c"
    break;

  case 381: /* perform_statement: perform_inline_varying_cond statement_list END_PERFORM  */
#line 1100 "parser/parser.y"
    {
        cg_varying_inline_end();
    }
#line 4016 "parser/parser.tab.c"
    break;

  case 382: /* perform_statement: perform_inline_until_cond statement_list END_PERFORM  */
#line 1104 "parser/parser.y"
    {
        cg_perform_inline_until_end();
    }
#line 4024 "parser/parser.tab.c"
    break;

  case 383: /* func_expr: value  */
#line 1112 "parser/parser.y"
          { sem_check_var_exists((yyvsp[0].sval)); (yyval.sval) = (yyvsp[0].sval); }
#line 4030 "parser/parser.tab.c"
    break;

  case 384: /* func_expr: LPARENTHESIS func_expr RPARENTHESIS  */
#line 1113 "parser/parser.y"
                                        { (yyval.sval) = str_wrap((yyvsp[-1].sval)); }
#line 4036 "parser/parser.tab.c"
    break;

  case 385: /* func_expr: func_expr PLUS func_expr  */
#line 1114 "parser/parser.y"
                             { (yyval.sval) = str_binop((yyvsp[-2].sval), "+", (yyvsp[0].sval)); }
#line 4042 "parser/parser.tab.c"
    break;

  case 386: /* func_expr: func_expr MINUS func_expr  */
#line 1115 "parser/parser.y"
                              { (yyval.sval) = str_binop((yyvsp[-2].sval), "-", (yyvsp[0].sval)); }
#line 4048 "parser/parser.tab.c"
    break;

  case 387: /* func_expr: func_expr MULTIPLY_OP func_expr  */
#line 1116 "parser/parser.y"
                                    { (yyval.sval) = str_binop((yyvsp[-2].sval), "*", (yyvsp[0].sval)); }
#line 4054 "parser/parser.tab.c"
    break;

  case 388: /* func_expr: func_expr DIVIDE_OP func_expr  */
#line 1117 "parser/parser.y"
                                  { (yyval.sval) = str_binop((yyvsp[-2].sval), "/", (yyvsp[0].sval)); }
#line 4060 "parser/parser.tab.c"
    break;

  case 389: /* func_expr: func_expr POWER func_expr  */
#line 1118 "parser/parser.y"
                              { (yyval.sval) = str_binop((yyvsp[-2].sval), "**", (yyvsp[0].sval)); }
#line 4066 "parser/parser.tab.c"
    break;

  case 390: /* func_name: IDENTIFIER  */
#line 1122 "parser/parser.y"
               { (yyval.sval) = (yyvsp[0].sval); }
#line 4072 "parser/parser.tab.c"
    break;

  case 391: /* func_name: LENGTH  */
#line 1123 "parser/parser.y"
           { (yyval.sval) = strdup("LENGTH"); }
#line 4078 "parser/parser.tab.c"
    break;

  case 392: /* func_args: func_expr  */
#line 1127 "parser/parser.y"
              { (yyval.sval) = (yyvsp[0].sval); }
#line 4084 "parser/parser.tab.c"
    break;

  case 393: /* func_args: func_args COMMA func_expr  */
#line 1129 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-2].sval)) + strlen((yyvsp[0].sval)) + 3);
        sprintf((yyval.sval), "%s, %s", (yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 4094 "parser/parser.tab.c"
    break;

  case 394: /* value: NUMERIC  */
#line 1137 "parser/parser.y"
            { (yyval.sval) = (yyvsp[0].sval); }
#line 4100 "parser/parser.tab.c"
    break;

  case 395: /* value: MINUS NUMERIC  */
#line 1139 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[0].sval)) + 2);
        sprintf((yyval.sval), "-%s", (yyvsp[0].sval));
        free((yyvsp[0].sval));
    }
#line 4110 "parser/parser.tab.c"
    break;

  case 396: /* value: PLUS NUMERIC  */
#line 1144 "parser/parser.y"
                 { (yyval.sval) = (yyvsp[0].sval); }
#line 4116 "parser/parser.tab.c"
    break;

  case 397: /* value: ALPHANUMERIC  */
#line 1145 "parser/parser.y"
                 { (yyval.sval) = (yyvsp[0].sval); }
#line 4122 "parser/parser.tab.c"
    break;

  case 398: /* value: identifier_reference  */
#line 1146 "parser/parser.y"
                         { (yyval.sval) = (yyvsp[0].sval); }
#line 4128 "parser/parser.tab.c"
    break;

  case 399: /* value: ZERO  */
#line 1147 "parser/parser.y"
         { (yyval.sval) = strdup("ZERO"); }
#line 4134 "parser/parser.tab.c"
    break;

  case 400: /* value: ZEROS  */
#line 1148 "parser/parser.y"
          { (yyval.sval) = strdup("ZEROS"); }
#line 4140 "parser/parser.tab.c"
    break;

  case 401: /* value: ZEROES  */
#line 1149 "parser/parser.y"
           { (yyval.sval) = strdup("ZEROES"); }
#line 4146 "parser/parser.tab.c"
    break;

  case 402: /* value: SPACE  */
#line 1150 "parser/parser.y"
          { (yyval.sval) = strdup("SPACE"); }
#line 4152 "parser/parser.tab.c"
    break;

  case 403: /* value: SPACES  */
#line 1151 "parser/parser.y"
           { (yyval.sval) = strdup("SPACES"); }
#line 4158 "parser/parser.tab.c"
    break;

  case 404: /* value: TRUE_KW  */
#line 1152 "parser/parser.y"
            { (yyval.sval) = strdup("TRUE"); }
#line 4164 "parser/parser.tab.c"
    break;

  case 405: /* value: FALSE_KW  */
#line 1153 "parser/parser.y"
             { (yyval.sval) = strdup("FALSE"); }
#line 4170 "parser/parser.tab.c"
    break;

  case 406: /* value: LENGTH OF identifier_reference  */
#line 1155 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[0].sval));
        (yyval.sval) = malloc(strlen((yyvsp[0].sval)) + 18);
        sprintf((yyval.sval), "FUNCTION LENGTH(%s)", (yyvsp[0].sval));
        free((yyvsp[0].sval));
    }
#line 4181 "parser/parser.tab.c"
    break;

  case 407: /* value: FUNCTION func_name LPARENTHESIS func_args RPARENTHESIS  */
#line 1162 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-3].sval)) + strlen((yyvsp[-1].sval)) + 12);
        sprintf((yyval.sval), "FUNCTION %s(%s)", (yyvsp[-3].sval), (yyvsp[-1].sval));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4191 "parser/parser.tab.c"
    break;

  case 408: /* value: FUNCTION func_name  */
#line 1168 "parser/parser.y"
  {
      (yyval.sval) = malloc(strlen((yyvsp[0].sval)) + 12);
      sprintf((yyval.sval), "FUNCTION %s()", (yyvsp[0].sval));
      free((yyvsp[0].sval));
  }
#line 4201 "parser/parser.tab.c"
    break;

  case 409: /* cond_val: value  */
#line 1176 "parser/parser.y"
          { (yyval.sval) = (yyvsp[0].sval); }
#line 4207 "parser/parser.tab.c"
    break;

  case 410: /* cond_val: cond_val PLUS value  */
#line 1178 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-2].sval)); sem_check_numeric((yyvsp[0].sval));
        (yyval.sval) = malloc(strlen((yyvsp[-2].sval)) + strlen((yyvsp[0].sval)) + 4);
        sprintf((yyval.sval), "%s + %s", (yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 4218 "parser/parser.tab.c"
    break;

  case 411: /* cond_val: cond_val MINUS value  */
#line 1185 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-2].sval)); sem_check_numeric((yyvsp[0].sval));
        (yyval.sval) = malloc(strlen((yyvsp[-2].sval)) + strlen((yyvsp[0].sval)) + 4);
        sprintf((yyval.sval), "%s - %s", (yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 4229 "parser/parser.tab.c"
    break;

  case 413: /* condition: NOT LPARENTHESIS condition RPARENTHESIS  */
#line 1195 "parser/parser.y"
                                            { cg_cond_not(); }
#line 4235 "parser/parser.tab.c"
    break;

  case 414: /* condition: condition AND condition  */
#line 1196 "parser/parser.y"
                            { cg_cond_logic("AND"); }
#line 4241 "parser/parser.tab.c"
    break;

  case 415: /* condition: condition OR condition  */
#line 1197 "parser/parser.y"
                           { cg_cond_logic("OR"); }
#line 4247 "parser/parser.tab.c"
    break;

  case 416: /* condition: condition OR literal_val  */
#line 1198 "parser/parser.y"
                             { cg_cond_or_value((yyvsp[0].sval), false); free((yyvsp[0].sval)); }
#line 4253 "parser/parser.tab.c"
    break;

  case 417: /* condition: identifier_reference  */
#line 1199 "parser/parser.y"
                         { sem_check_var_exists((yyvsp[0].sval)); cg_cond_name((yyvsp[0].sval), false); free((yyvsp[0].sval)); }
#line 4259 "parser/parser.tab.c"
    break;

  case 418: /* condition: NOT identifier_reference  */
#line 1200 "parser/parser.y"
                             { sem_check_var_exists((yyvsp[0].sval)); cg_cond_name((yyvsp[0].sval), true); free((yyvsp[0].sval)); }
#line 4265 "parser/parser.tab.c"
    break;

  case 419: /* condition: cond_val EQUAL cond_val  */
#line 1201 "parser/parser.y"
                            { sem_check_var_exists((yyvsp[-2].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-2].sval), "==", (yyvsp[0].sval)); free((yyvsp[-2].sval)); free((yyvsp[0].sval)); }
#line 4271 "parser/parser.tab.c"
    break;

  case 420: /* condition: cond_val EQUAL TO cond_val  */
#line 1202 "parser/parser.y"
                               { sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-3].sval), "==", (yyvsp[0].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval)); }
#line 4277 "parser/parser.tab.c"
    break;

  case 421: /* condition: cond_val NOT EQUAL cond_val  */
#line 1203 "parser/parser.y"
                                { sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-3].sval), "!=", (yyvsp[0].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval)); }
#line 4283 "parser/parser.tab.c"
    break;

  case 422: /* condition: cond_val NOT EQUAL TO cond_val  */
#line 1204 "parser/parser.y"
                                   { sem_check_var_exists((yyvsp[-4].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-4].sval), "!=", (yyvsp[0].sval)); free((yyvsp[-4].sval)); free((yyvsp[0].sval)); }
#line 4289 "parser/parser.tab.c"
    break;

  case 423: /* condition: cond_val GREATERTHAN cond_val  */
#line 1205 "parser/parser.y"
                                  { sem_check_var_exists((yyvsp[-2].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-2].sval), ">", (yyvsp[0].sval)); free((yyvsp[-2].sval)); free((yyvsp[0].sval)); }
#line 4295 "parser/parser.tab.c"
    break;

  case 424: /* condition: cond_val GREATER THAN cond_val  */
#line 1206 "parser/parser.y"
                                   { sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-3].sval), ">", (yyvsp[0].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval)); }
#line 4301 "parser/parser.tab.c"
    break;

  case 425: /* condition: cond_val GREATER cond_val  */
#line 1207 "parser/parser.y"
                              { sem_check_var_exists((yyvsp[-2].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-2].sval), ">", (yyvsp[0].sval)); free((yyvsp[-2].sval)); free((yyvsp[0].sval)); }
#line 4307 "parser/parser.tab.c"
    break;

  case 426: /* condition: cond_val NOT GREATER cond_val  */
#line 1208 "parser/parser.y"
                                  { sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-3].sval), "<=", (yyvsp[0].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval)); }
#line 4313 "parser/parser.tab.c"
    break;

  case 427: /* condition: cond_val NOT GREATER THAN cond_val  */
#line 1209 "parser/parser.y"
                                       { sem_check_var_exists((yyvsp[-4].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-4].sval), "<=", (yyvsp[0].sval)); free((yyvsp[-4].sval)); free((yyvsp[0].sval)); }
#line 4319 "parser/parser.tab.c"
    break;

  case 428: /* condition: cond_val NOT GREATERTHAN cond_val  */
#line 1210 "parser/parser.y"
                                      { sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-3].sval), "<=", (yyvsp[0].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval)); }
#line 4325 "parser/parser.tab.c"
    break;

  case 429: /* condition: cond_val LESS cond_val  */
#line 1211 "parser/parser.y"
                           { sem_check_var_exists((yyvsp[-2].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-2].sval), "<", (yyvsp[0].sval)); free((yyvsp[-2].sval)); free((yyvsp[0].sval)); }
#line 4331 "parser/parser.tab.c"
    break;

  case 430: /* condition: cond_val LESS THAN cond_val  */
#line 1212 "parser/parser.y"
                                { sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-3].sval), "<", (yyvsp[0].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval)); }
#line 4337 "parser/parser.tab.c"
    break;

  case 431: /* condition: cond_val NOT LESS cond_val  */
#line 1213 "parser/parser.y"
                               { sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-3].sval), ">=", (yyvsp[0].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval)); }
#line 4343 "parser/parser.tab.c"
    break;

  case 432: /* condition: cond_val NOT LESS THAN cond_val  */
#line 1214 "parser/parser.y"
                                    { sem_check_var_exists((yyvsp[-4].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-4].sval), ">=", (yyvsp[0].sval)); free((yyvsp[-4].sval)); free((yyvsp[0].sval)); }
#line 4349 "parser/parser.tab.c"
    break;

  case 433: /* condition: cond_val EQUALORLESS cond_val  */
#line 1215 "parser/parser.y"
                                  { sem_check_var_exists((yyvsp[-2].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-2].sval), "<=", (yyvsp[0].sval)); free((yyvsp[-2].sval)); free((yyvsp[0].sval)); }
#line 4355 "parser/parser.tab.c"
    break;

  case 434: /* condition: cond_val EQUALORGREATER cond_val  */
#line 1216 "parser/parser.y"
                                     { sem_check_var_exists((yyvsp[-2].sval)); sem_check_var_exists((yyvsp[0].sval)); cg_cond_cmp((yyvsp[-2].sval), ">=", (yyvsp[0].sval)); free((yyvsp[-2].sval)); free((yyvsp[0].sval)); }
#line 4361 "parser/parser.tab.c"
    break;

  case 435: /* condition: cond_val IS NUMERIC_KW  */
#line 1217 "parser/parser.y"
                           { sem_check_var_exists((yyvsp[-2].sval)); cg_cond_is_numeric((yyvsp[-2].sval), false); free((yyvsp[-2].sval)); }
#line 4367 "parser/parser.tab.c"
    break;

  case 436: /* condition: cond_val IS NOT NUMERIC_KW  */
#line 1218 "parser/parser.y"
                               { sem_check_var_exists((yyvsp[-3].sval)); cg_cond_is_numeric((yyvsp[-3].sval), true); free((yyvsp[-3].sval)); }
#line 4373 "parser/parser.tab.c"
    break;

  case 437: /* condition: condition AND literal_val  */
#line 1219 "parser/parser.y"
                              { cg_cond_and_value((yyvsp[0].sval), false); free((yyvsp[0].sval)); }
#line 4379 "parser/parser.tab.c"
    break;

  case 438: /* condition: condition AND NOT literal_val  */
#line 1220 "parser/parser.y"
                                  { cg_cond_and_value((yyvsp[0].sval), true); free((yyvsp[0].sval)); }
#line 4385 "parser/parser.tab.c"
    break;

  case 439: /* condition: condition OR NOT literal_val  */
#line 1221 "parser/parser.y"
                                 { cg_cond_or_value((yyvsp[0].sval), true); free((yyvsp[0].sval)); }
#line 4391 "parser/parser.tab.c"
    break;

  case 440: /* display_arguments: display_argument  */
#line 1226 "parser/parser.y"
                     { (yyval.sval) = (yyvsp[0].sval); }
#line 4397 "parser/parser.tab.c"
    break;

  case 441: /* display_arguments: display_arguments display_argument  */
#line 1227 "parser/parser.y"
                                       { (yyval.sval) = (yyvsp[-1].sval); free((yyvsp[0].sval)); }
#line 4403 "parser/parser.tab.c"
    break;

  case 442: /* display_arguments: display_arguments COMMA display_argument  */
#line 1228 "parser/parser.y"
                                             { (yyval.sval) = (yyvsp[-2].sval); free((yyvsp[0].sval)); }
#line 4409 "parser/parser.tab.c"
    break;

  case 443: /* display_arguments: display_arguments display_at_clause display_argument  */
#line 1229 "parser/parser.y"
                                                         { (yyval.sval) = (yyvsp[-2].sval); free((yyvsp[0].sval)); }
#line 4415 "parser/parser.tab.c"
    break;

  case 444: /* display_argument: value  */
#line 1234 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[0].sval));
        cg_display_item((yyvsp[0].sval));
        (yyval.sval) = (yyvsp[0].sval);
    }
#line 4425 "parser/parser.tab.c"
    break;

  case 445: /* size_error_head: ON SIZE ERROR  */
#line 1242 "parser/parser.y"
                  { cg_exc_begin(false); }
#line 4431 "parser/parser.tab.c"
    break;

  case 446: /* size_error_head: SIZE ERROR  */
#line 1243 "parser/parser.y"
               { cg_exc_begin(false); }
#line 4437 "parser/parser.tab.c"
    break;

  case 447: /* not_size_error_head: NOT_EXC_SIZE ON SIZE ERROR  */
#line 1247 "parser/parser.y"
                               { cg_exc_begin(true); }
#line 4443 "parser/parser.tab.c"
    break;

  case 448: /* not_size_error_head: NOT_EXC_SIZE SIZE ERROR  */
#line 1248 "parser/parser.y"
                            { cg_exc_begin(true); }
#line 4449 "parser/parser.tab.c"
    break;

  case 449: /* size_error_clause: size_error_head statement_list  */
#line 1252 "parser/parser.y"
                                   { cg_exc_end(); }
#line 4455 "parser/parser.tab.c"
    break;

  case 450: /* not_size_error_clause: not_size_error_head statement_list  */
#line 1256 "parser/parser.y"
                                       { cg_exc_end(); }
#line 4461 "parser/parser.tab.c"
    break;

  case 454: /* move_statement: MOVE value TO identifier_list  */
#line 1267 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-2].sval));
        sem_check_var_exists((yyvsp[0].sval));
        cg_move((yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 4472 "parser/parser.tab.c"
    break;

  case 455: /* move_statement: MOVE ALL value TO identifier_list  */
#line 1274 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-2].sval));
        sem_check_var_exists((yyvsp[0].sval));
        cg_move_all((yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 4483 "parser/parser.tab.c"
    break;

  case 456: /* move_statement: MOVE CORRESPONDING value TO identifier_list  */
#line 1281 "parser/parser.y"
  {
      sem_check_var_exists((yyvsp[-2].sval));
      sem_check_var_exists((yyvsp[0].sval));
      cg_move_corr((yyvsp[-2].sval), (yyvsp[0].sval));
      free((yyvsp[-2].sval)); free((yyvsp[0].sval));
  }
#line 4494 "parser/parser.tab.c"
    break;

  case 457: /* identifier_list: identifier_reference  */
#line 1290 "parser/parser.y"
                         { (yyval.sval) = (yyvsp[0].sval); }
#line 4500 "parser/parser.tab.c"
    break;

  case 458: /* identifier_list: identifier_list identifier_reference  */
#line 1292 "parser/parser.y"
    {
        char *temp = realloc((yyvsp[-1].sval), strlen((yyvsp[-1].sval)) + strlen((yyvsp[0].sval)) + 2);
        strcat(temp, " ");
        strcat(temp, (yyvsp[0].sval));
        (yyval.sval) = temp;
        free((yyvsp[0].sval));
    }
#line 4512 "parser/parser.tab.c"
    break;

  case 459: /* identifier_list: identifier_list COMMA identifier_reference  */
#line 1300 "parser/parser.y"
    {
        char *temp = realloc((yyvsp[-2].sval), strlen((yyvsp[-2].sval)) + strlen((yyvsp[0].sval)) + 2);
        strcat(temp, " ");
        strcat(temp, (yyvsp[0].sval));
        (yyval.sval) = temp;
        free((yyvsp[0].sval));
    }
#line 4524 "parser/parser.tab.c"
    break;

  case 460: /* accept_from_fmt: %empty  */
#line 1310 "parser/parser.y"
           { (yyval.sval) = NULL; }
#line 4530 "parser/parser.tab.c"
    break;

  case 461: /* accept_from_fmt: IDENTIFIER  */
#line 1311 "parser/parser.y"
               { (yyval.sval) = (yyvsp[0].sval); }
#line 4536 "parser/parser.tab.c"
    break;

  case 462: /* accept_statement: ACCEPT identifier_reference  */
#line 1316 "parser/parser.y"
  {
      sem_check_var_exists((yyvsp[0].sval));
      cg_accept((yyvsp[0].sval));
      free((yyvsp[0].sval));
  }
#line 4546 "parser/parser.tab.c"
    break;

  case 463: /* accept_statement: ACCEPT identifier_reference FROM IDENTIFIER accept_from_fmt  */
#line 1322 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-3].sval));
        cg_accept_from((yyvsp[-3].sval), (yyvsp[-1].sval), (yyvsp[0].sval));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval)); free((yyvsp[0].sval));
    }
#line 4556 "parser/parser.tab.c"
    break;

  case 464: /* accept_statement: ACCEPT identifier_reference display_at_clause  */
#line 1328 "parser/parser.y"
  {
      sem_check_var_exists((yyvsp[-1].sval));
      cg_accept((yyvsp[-1].sval));
      free((yyvsp[-1].sval));
  }
#line 4566 "parser/parser.tab.c"
    break;

  case 465: /* search_head: SEARCH IDENTIFIER  */
#line 1336 "parser/parser.y"
                      { sem_check_var_exists((yyvsp[0].sval)); cg_search_start((yyvsp[0].sval), false); free((yyvsp[0].sval)); }
#line 4572 "parser/parser.tab.c"
    break;

  case 466: /* search_head: SEARCH ALL IDENTIFIER  */
#line 1337 "parser/parser.y"
                          { sem_check_var_exists((yyvsp[0].sval)); cg_search_start((yyvsp[0].sval), true); free((yyvsp[0].sval)); }
#line 4578 "parser/parser.tab.c"
    break;

  case 468: /* $@14: %empty  */
#line 1342 "parser/parser.y"
           { cg_search_at_end_begin(); }
#line 4584 "parser/parser.tab.c"
    break;

  case 469: /* search_at_end: AT END $@14 statement_list  */
#line 1342 "parser/parser.y"
                                                        { cg_search_at_end_end(); }
#line 4590 "parser/parser.tab.c"
    break;

  case 470: /* $@15: %empty  */
#line 1346 "parser/parser.y"
         { cg_search_when_begin(); }
#line 4596 "parser/parser.tab.c"
    break;

  case 471: /* $@16: %empty  */
#line 1346 "parser/parser.y"
                                               { cg_search_when_cond(); }
#line 4602 "parser/parser.tab.c"
    break;

  case 472: /* search_when: WHEN $@15 condition $@16 statement_list  */
#line 1347 "parser/parser.y"
                   { cg_search_when_end(); }
#line 4608 "parser/parser.tab.c"
    break;

  case 475: /* search_statement: search_head search_at_end search_whens END_SEARCH  */
#line 1356 "parser/parser.y"
                                                      { cg_search_end(); }
#line 4614 "parser/parser.tab.c"
    break;

  case 476: /* value_list: value  */
#line 1360 "parser/parser.y"
          { (yyval.sval) = (yyvsp[0].sval); }
#line 4620 "parser/parser.tab.c"
    break;

  case 477: /* value_list: value_list value  */
#line 1362 "parser/parser.y"
    {
        char *temp = realloc((yyvsp[-1].sval), strlen((yyvsp[-1].sval)) + strlen((yyvsp[0].sval)) + 2);
        strcat(temp, " ");
        strcat(temp, (yyvsp[0].sval));
        (yyval.sval) = temp;
        free((yyvsp[0].sval));
    }
#line 4632 "parser/parser.tab.c"
    break;

  case 478: /* value_list: value_list COMMA value  */
#line 1370 "parser/parser.y"
    {
        char *temp = realloc((yyvsp[-2].sval), strlen((yyvsp[-2].sval)) + strlen((yyvsp[0].sval)) + 2);
        strcat(temp, " ");
        strcat(temp, (yyvsp[0].sval));
        (yyval.sval) = temp;
        free((yyvsp[0].sval));
    }
#line 4644 "parser/parser.tab.c"
    break;

  case 479: /* arith_body: ADD value_list TO identifier_list optional_rounded  */
#line 1381 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_add((yyvsp[-3].sval), (yyvsp[-1].sval), NULL, (yyvsp[0].ival));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4654 "parser/parser.tab.c"
    break;

  case 480: /* arith_body: ADD value_list TO identifier_list GIVING identifier_list optional_rounded  */
#line 1387 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-5].sval)); sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_add((yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval), (yyvsp[0].ival));
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4664 "parser/parser.tab.c"
    break;

  case 481: /* arith_body: ADD value_list GIVING identifier_list optional_rounded  */
#line 1393 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_add((yyvsp[-3].sval), NULL, (yyvsp[-1].sval), (yyvsp[0].ival));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4674 "parser/parser.tab.c"
    break;

  case 482: /* arith_body: ADD CORRESPONDING value TO identifier_reference optional_rounded  */
#line 1399 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[-1].sval));
        cg_add_corr((yyvsp[-3].sval), (yyvsp[-1].sval), (yyvsp[0].ival));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4684 "parser/parser.tab.c"
    break;

  case 483: /* arith_body: SUBTRACT CORRESPONDING value FROM identifier_reference optional_rounded  */
#line 1405 "parser/parser.y"
    {
        sem_check_var_exists((yyvsp[-3].sval)); sem_check_var_exists((yyvsp[-1].sval));
        cg_subtract_corr((yyvsp[-3].sval), (yyvsp[-1].sval), (yyvsp[0].ival));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4694 "parser/parser.tab.c"
    break;

  case 484: /* arith_body: SUBTRACT value_list FROM identifier_list optional_rounded  */
#line 1411 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_subtract((yyvsp[-3].sval), (yyvsp[-1].sval), NULL, (yyvsp[0].ival));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4704 "parser/parser.tab.c"
    break;

  case 485: /* arith_body: SUBTRACT value_list FROM identifier_list GIVING identifier_list optional_rounded  */
#line 1417 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-5].sval)); sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_subtract((yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval), (yyvsp[0].ival));
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4714 "parser/parser.tab.c"
    break;

  case 486: /* arith_body: MULTIPLY value BY identifier_list optional_rounded  */
#line 1423 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_multiply((yyvsp[-3].sval), (yyvsp[-1].sval), NULL, (yyvsp[0].ival));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4724 "parser/parser.tab.c"
    break;

  case 487: /* arith_body: MULTIPLY value BY identifier_list GIVING identifier_list optional_rounded  */
#line 1429 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-5].sval)); sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_multiply((yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval), (yyvsp[0].ival));
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4734 "parser/parser.tab.c"
    break;

  case 488: /* arith_body: DIVIDE value BY value GIVING identifier_list optional_rounded REMAINDER identifier_reference  */
#line 1435 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-7].sval)); sem_check_numeric((yyvsp[-5].sval)); sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[0].sval));
        cg_divide((yyvsp[-7].sval), (yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[0].sval), false, (yyvsp[-2].ival));
        free((yyvsp[-7].sval)); free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval));
    }
#line 4744 "parser/parser.tab.c"
    break;

  case 489: /* arith_body: DIVIDE value BY value GIVING identifier_list optional_rounded  */
#line 1441 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-5].sval)); sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_divide((yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval), NULL, false, (yyvsp[0].ival));
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4754 "parser/parser.tab.c"
    break;

  case 490: /* arith_body: DIVIDE value INTO identifier_list optional_rounded  */
#line 1447 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_divide((yyvsp[-3].sval), (yyvsp[-1].sval), NULL, NULL, true, (yyvsp[0].ival));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4764 "parser/parser.tab.c"
    break;

  case 491: /* arith_body: DIVIDE value INTO value GIVING identifier_list optional_rounded  */
#line 1453 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-5].sval)); sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[-1].sval));
        cg_divide((yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval), NULL, true, (yyvsp[0].ival));
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4774 "parser/parser.tab.c"
    break;

  case 492: /* arith_body: DIVIDE value INTO value GIVING identifier_list optional_rounded REMAINDER identifier_reference  */
#line 1459 "parser/parser.y"
    {
        sem_check_numeric((yyvsp[-7].sval)); sem_check_numeric((yyvsp[-5].sval)); sem_check_numeric((yyvsp[-3].sval)); sem_check_numeric((yyvsp[0].sval));
        cg_divide((yyvsp[-7].sval), (yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[0].sval), true, (yyvsp[-2].ival));
        free((yyvsp[-7].sval)); free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[0].sval));
    }
#line 4784 "parser/parser.tab.c"
    break;

  case 493: /* arithmetic_statement: arith_body  */
#line 1467 "parser/parser.y"
               { cg_arith_flush(); }
#line 4790 "parser/parser.tab.c"
    break;

  case 495: /* subscript: IDENTIFIER  */
#line 1472 "parser/parser.y"
               { sem_check_numeric((yyvsp[0].sval)); (yyval.sval) = (yyvsp[0].sval); }
#line 4796 "parser/parser.tab.c"
    break;

  case 496: /* subscript: NUMERIC  */
#line 1473 "parser/parser.y"
            { (yyval.sval) = (yyvsp[0].sval); }
#line 4802 "parser/parser.tab.c"
    break;

  case 497: /* subscript: subscript PLUS subscript  */
#line 1475 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-2].sval)) + strlen((yyvsp[0].sval)) + 4);
        sprintf((yyval.sval), "%s + %s", (yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 4812 "parser/parser.tab.c"
    break;

  case 498: /* subscript: subscript MINUS subscript  */
#line 1481 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-2].sval)) + strlen((yyvsp[0].sval)) + 4);
        sprintf((yyval.sval), "%s - %s", (yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 4822 "parser/parser.tab.c"
    break;

  case 499: /* identifier_reference: IDENTIFIER  */
#line 1489 "parser/parser.y"
               { (yyval.sval) = (yyvsp[0].sval); }
#line 4828 "parser/parser.tab.c"
    break;

  case 500: /* identifier_reference: IDENTIFIER OF IDENTIFIER  */
#line 1491 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-2].sval)) + strlen((yyvsp[0].sval)) + 5);
        sprintf((yyval.sval), "%s OF %s", (yyvsp[-2].sval), (yyvsp[0].sval));
        free((yyvsp[-2].sval)); free((yyvsp[0].sval));
    }
#line 4838 "parser/parser.tab.c"
    break;

  case 501: /* identifier_reference: IDENTIFIER LPARENTHESIS subscript RPARENTHESIS  */
#line 1497 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-3].sval)) + strlen((yyvsp[-1].sval)) + 3);
        sprintf((yyval.sval), "%s(%s)", (yyvsp[-3].sval), (yyvsp[-1].sval));
        free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4848 "parser/parser.tab.c"
    break;

  case 502: /* identifier_reference: IDENTIFIER LPARENTHESIS subscript COLON subscript RPARENTHESIS  */
#line 1503 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-5].sval)) + strlen((yyvsp[-3].sval)) + strlen((yyvsp[-1].sval)) + 4);
        sprintf((yyval.sval), "%s(%s:%s)", (yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval));
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4858 "parser/parser.tab.c"
    break;

  case 503: /* identifier_reference: IDENTIFIER LPARENTHESIS subscript COLON RPARENTHESIS  */
#line 1509 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-4].sval)) + strlen((yyvsp[-2].sval)) + 4);
        sprintf((yyval.sval), "%s(%s:)", (yyvsp[-4].sval), (yyvsp[-2].sval));
        free((yyvsp[-4].sval)); free((yyvsp[-2].sval));
    }
#line 4868 "parser/parser.tab.c"
    break;

  case 504: /* identifier_reference: IDENTIFIER LPARENTHESIS subscript COMMA subscript RPARENTHESIS  */
#line 1515 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-5].sval)) + strlen((yyvsp[-3].sval)) + strlen((yyvsp[-1].sval)) + 4);
        sprintf((yyval.sval), "%s(%s,%s)", (yyvsp[-5].sval), (yyvsp[-3].sval), (yyvsp[-1].sval));
        free((yyvsp[-5].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4878 "parser/parser.tab.c"
    break;

  case 505: /* identifier_reference: IDENTIFIER LPARENTHESIS subscript RPARENTHESIS LPARENTHESIS subscript COLON subscript RPARENTHESIS  */
#line 1521 "parser/parser.y"
    {
        (yyval.sval) = malloc(strlen((yyvsp[-8].sval)) + strlen((yyvsp[-6].sval)) + strlen((yyvsp[-3].sval)) + strlen((yyvsp[-1].sval)) + 6);
        sprintf((yyval.sval), "%s(%s)(%s:%s)", (yyvsp[-8].sval), (yyvsp[-6].sval), (yyvsp[-3].sval), (yyvsp[-1].sval));
        free((yyvsp[-8].sval)); free((yyvsp[-6].sval)); free((yyvsp[-3].sval)); free((yyvsp[-1].sval));
    }
#line 4888 "parser/parser.tab.c"
    break;

  case 506: /* stop_statement: STOP RUN  */
#line 1529 "parser/parser.y"
             { cg_stop_run(); }
#line 4894 "parser/parser.tab.c"
    break;

  case 507: /* stop_statement: GOBACK  */
#line 1530 "parser/parser.y"
           { cg_goback(); }
#line 4900 "parser/parser.tab.c"
    break;


#line 4904 "parser/parser.tab.c"

      default: break;
    }
  /* User semantic actions sometimes alter yychar, and that requires
     that yytoken be updated with the new translation.  We take the
     approach of translating immediately before every use of yytoken.
     One alternative is translating here after every semantic action,
     but that translation would be missed if the semantic action invokes
     YYABORT, YYACCEPT, or YYERROR immediately after altering yychar or
     if it invokes YYBACKUP.  In the case of YYABORT or YYACCEPT, an
     incorrect destructor might then be invoked immediately.  In the
     case of YYERROR or YYBACKUP, subsequent parser actions might lead
     to an incorrect destructor call or verbose syntax error message
     before the lookahead is translated.  */
  YY_SYMBOL_PRINT ("-> $$ =", YY_CAST (yysymbol_kind_t, yyr1[yyn]), &yyval, &yyloc);

  YYPOPSTACK (yylen);
  yylen = 0;

  *++yyvsp = yyval;

  /* Now 'shift' the result of the reduction.  Determine what state
     that goes to, based on the state we popped back to and the rule
     number reduced by.  */
  {
    const int yylhs = yyr1[yyn] - YYNTOKENS;
    const int yyi = yypgoto[yylhs] + *yyssp;
    yystate = (0 <= yyi && yyi <= YYLAST && yycheck[yyi] == *yyssp
               ? yytable[yyi]
               : yydefgoto[yylhs]);
  }

  goto yynewstate;


/*--------------------------------------.
| yyerrlab -- here on detecting error.  |
`--------------------------------------*/
yyerrlab:
  /* Make sure we have latest lookahead translation.  See comments at
     user semantic actions for why this is necessary.  */
  yytoken = yychar == YYEMPTY ? YYSYMBOL_YYEMPTY : YYTRANSLATE (yychar);
  /* If not already recovering from an error, report this error.  */
  if (!yyerrstatus)
    {
      ++yynerrs;
      yyerror (YY_("syntax error"));
    }

  if (yyerrstatus == 3)
    {
      /* If just tried and failed to reuse lookahead token after an
         error, discard it.  */

      if (yychar <= YYEOF)
        {
          /* Return failure if at end of input.  */
          if (yychar == YYEOF)
            YYABORT;
        }
      else
        {
          yydestruct ("Error: discarding",
                      yytoken, &yylval);
          yychar = YYEMPTY;
        }
    }

  /* Else will try to reuse lookahead token after shifting the error
     token.  */
  goto yyerrlab1;


/*---------------------------------------------------.
| yyerrorlab -- error raised explicitly by YYERROR.  |
`---------------------------------------------------*/
yyerrorlab:
  /* Pacify compilers when the user code never invokes YYERROR and the
     label yyerrorlab therefore never appears in user code.  */
  if (0)
    YYERROR;
  ++yynerrs;

  /* Do not reclaim the symbols of the rule whose action triggered
     this YYERROR.  */
  YYPOPSTACK (yylen);
  yylen = 0;
  YY_STACK_PRINT (yyss, yyssp);
  yystate = *yyssp;
  goto yyerrlab1;


/*-------------------------------------------------------------.
| yyerrlab1 -- common code for both syntax error and YYERROR.  |
`-------------------------------------------------------------*/
yyerrlab1:
  yyerrstatus = 3;      /* Each real token shifted decrements this.  */

  /* Pop stack until we find a state that shifts the error token.  */
  for (;;)
    {
      yyn = yypact[yystate];
      if (!yypact_value_is_default (yyn))
        {
          yyn += YYSYMBOL_YYerror;
          if (0 <= yyn && yyn <= YYLAST && yycheck[yyn] == YYSYMBOL_YYerror)
            {
              yyn = yytable[yyn];
              if (0 < yyn)
                break;
            }
        }

      /* Pop the current state because it cannot handle the error token.  */
      if (yyssp == yyss)
        YYABORT;


      yydestruct ("Error: popping",
                  YY_ACCESSING_SYMBOL (yystate), yyvsp);
      YYPOPSTACK (1);
      yystate = *yyssp;
      YY_STACK_PRINT (yyss, yyssp);
    }

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END


  /* Shift the error token.  */
  YY_SYMBOL_PRINT ("Shifting", YY_ACCESSING_SYMBOL (yyn), yyvsp, yylsp);

  yystate = yyn;
  goto yynewstate;


/*-------------------------------------.
| yyacceptlab -- YYACCEPT comes here.  |
`-------------------------------------*/
yyacceptlab:
  yyresult = 0;
  goto yyreturnlab;


/*-----------------------------------.
| yyabortlab -- YYABORT comes here.  |
`-----------------------------------*/
yyabortlab:
  yyresult = 1;
  goto yyreturnlab;


/*-----------------------------------------------------------.
| yyexhaustedlab -- YYNOMEM (memory exhaustion) comes here.  |
`-----------------------------------------------------------*/
yyexhaustedlab:
  yyerror (YY_("memory exhausted"));
  yyresult = 2;
  goto yyreturnlab;


/*----------------------------------------------------------.
| yyreturnlab -- parsing is finished, clean up and return.  |
`----------------------------------------------------------*/
yyreturnlab:
  if (yychar != YYEMPTY)
    {
      /* Make sure we have latest lookahead translation.  See comments at
         user semantic actions for why this is necessary.  */
      yytoken = YYTRANSLATE (yychar);
      yydestruct ("Cleanup: discarding lookahead",
                  yytoken, &yylval);
    }
  /* Do not reclaim the symbols of the rule whose action triggered
     this YYABORT or YYACCEPT.  */
  YYPOPSTACK (yylen);
  YY_STACK_PRINT (yyss, yyssp);
  while (yyssp != yyss)
    {
      yydestruct ("Cleanup: popping",
                  YY_ACCESSING_SYMBOL (+*yyssp), yyvsp);
      YYPOPSTACK (1);
    }
#ifndef yyoverflow
  if (yyss != yyssa)
    YYSTACK_FREE (yyss);
#endif

  return yyresult;
}

#line 1533 "parser/parser.y"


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
