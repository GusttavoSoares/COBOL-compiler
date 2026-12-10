/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison interface for Yacc-like parsers in C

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

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

#ifndef YY_YY_PARSER_PARSER_TAB_H_INCLUDED
# define YY_YY_PARSER_PARSER_TAB_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 1
#endif
#if YYDEBUG
extern int yydebug;
#endif

/* Token kinds.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,                     /* "end of file"  */
    YYerror = 256,                 /* error  */
    YYUNDEF = 257,                 /* "invalid token"  */
    IDENTIFICATION = 258,          /* IDENTIFICATION  */
    ENVIRONMENT = 259,             /* ENVIRONMENT  */
    DATA = 260,                    /* DATA  */
    PROCEDURE = 261,               /* PROCEDURE  */
    DIVISION = 262,                /* DIVISION  */
    SECTION = 263,                 /* SECTION  */
    PROGRAM_ID = 264,              /* PROGRAM_ID  */
    CONFIGURATION = 265,           /* CONFIGURATION  */
    INPUT_OUTPUT = 266,            /* INPUT_OUTPUT  */
    FILE_TOKEN = 267,              /* FILE_TOKEN  */
    WORKING_STORAGE = 268,         /* WORKING_STORAGE  */
    LOCAL_STORAGE = 269,           /* LOCAL_STORAGE  */
    LINKAGE = 270,                 /* LINKAGE  */
    SCREEN = 271,                  /* SCREEN  */
    SOURCE_COMPUTER = 272,         /* SOURCE_COMPUTER  */
    OBJECT_COMPUTER = 273,         /* OBJECT_COMPUTER  */
    SPECIAL_NAMES = 274,           /* SPECIAL_NAMES  */
    DECIMAL_POINT = 275,           /* DECIMAL_POINT  */
    FILE_CONTROL = 276,            /* FILE_CONTROL  */
    IO_CONTROL = 277,              /* IO_CONTROL  */
    SELECT = 278,                  /* SELECT  */
    ASSIGN = 279,                  /* ASSIGN  */
    LINE = 280,                    /* LINE  */
    SEQUENTIAL = 281,              /* SEQUENTIAL  */
    OF = 282,                      /* OF  */
    FD = 283,                      /* FD  */
    OR = 284,                      /* OR  */
    AND = 285,                     /* AND  */
    PIC = 286,                     /* PIC  */
    PICTURE = 287,                 /* PICTURE  */
    COMP = 288,                    /* COMP  */
    VALUE = 289,                   /* VALUE  */
    VALUES = 290,                  /* VALUES  */
    REDEFINES = 291,               /* REDEFINES  */
    THRU = 292,                    /* THRU  */
    USAGE = 293,                   /* USAGE  */
    ROUNDED = 294,                 /* ROUNDED  */
    COLUMN = 295,                  /* COLUMN  */
    DISPLAY = 296,                 /* DISPLAY  */
    ACCEPT = 297,                  /* ACCEPT  */
    MOVE = 298,                    /* MOVE  */
    TO = 299,                      /* TO  */
    PERFORM = 300,                 /* PERFORM  */
    VARYING = 301,                 /* VARYING  */
    FROM = 302,                    /* FROM  */
    FOR = 303,                     /* FOR  */
    BY = 304,                      /* BY  */
    UNTIL = 305,                   /* UNTIL  */
    TIMES = 306,                   /* TIMES  */
    END_PERFORM = 307,             /* END_PERFORM  */
    IF = 308,                      /* IF  */
    THEN = 309,                    /* THEN  */
    ELSE = 310,                    /* ELSE  */
    END_IF = 311,                  /* END_IF  */
    ADD = 312,                     /* ADD  */
    SUBTRACT = 313,                /* SUBTRACT  */
    MULTIPLY = 314,                /* MULTIPLY  */
    DIVIDE = 315,                  /* DIVIDE  */
    COMPUTE = 316,                 /* COMPUTE  */
    GIVING = 317,                  /* GIVING  */
    INTO = 318,                    /* INTO  */
    STOP = 319,                    /* STOP  */
    RUN = 320,                     /* RUN  */
    GOBACK = 321,                  /* GOBACK  */
    EXIT_TOKEN = 322,              /* EXIT_TOKEN  */
    CONTINUE = 323,                /* CONTINUE  */
    GO = 324,                      /* GO  */
    INITIALIZE = 325,              /* INITIALIZE  */
    ALPHANUMERIC_KW = 326,         /* ALPHANUMERIC_KW  */
    NUMERIC_KW = 327,              /* NUMERIC_KW  */
    CALL = 328,                    /* CALL  */
    USING = 329,                   /* USING  */
    COPY = 330,                    /* COPY  */
    LENGTH = 331,                  /* LENGTH  */
    END = 332,                     /* END  */
    END_READ = 333,                /* END_READ  */
    PROGRAM = 334,                 /* PROGRAM  */
    ZERO = 335,                    /* ZERO  */
    ZEROS = 336,                   /* ZEROS  */
    ZEROES = 337,                  /* ZEROES  */
    SPACE = 338,                   /* SPACE  */
    SPACES = 339,                  /* SPACES  */
    DOT = 340,                     /* DOT  */
    COLON = 341,                   /* COLON  */
    PLUS = 342,                    /* PLUS  */
    MINUS = 343,                   /* MINUS  */
    EQUAL = 344,                   /* EQUAL  */
    LESS = 345,                    /* LESS  */
    GREATER = 346,                 /* GREATER  */
    THAN = 347,                    /* THAN  */
    MULTIPLY_OP = 348,             /* MULTIPLY_OP  */
    DIVIDE_OP = 349,               /* DIVIDE_OP  */
    POWER = 350,                   /* POWER  */
    GREATERTHAN = 351,             /* GREATERTHAN  */
    EQUALORLESS = 352,             /* EQUALORLESS  */
    EQUALORGREATER = 353,          /* EQUALORGREATER  */
    LPARENTHESIS = 354,            /* LPARENTHESIS  */
    RPARENTHESIS = 355,            /* RPARENTHESIS  */
    COMMA = 356,                   /* COMMA  */
    IDENTIFIER = 357,              /* IDENTIFIER  */
    NUMERIC = 358,                 /* NUMERIC  */
    ALPHANUMERIC = 359,            /* ALPHANUMERIC  */
    PIC_STRING = 360,              /* PIC_STRING  */
    PARAGRAPH_NAME = 361,          /* PARAGRAPH_NAME  */
    REMAINDER = 362,               /* REMAINDER  */
    ON = 363,                      /* ON  */
    SIZE = 364,                    /* SIZE  */
    ERROR = 365,                   /* ERROR  */
    FUNCTION = 366,                /* FUNCTION  */
    OCCURS = 367,                  /* OCCURS  */
    INDEXED = 368,                 /* INDEXED  */
    SET = 369,                     /* SET  */
    SEARCH = 370,                  /* SEARCH  */
    AT = 371,                      /* AT  */
    WHEN = 372,                    /* WHEN  */
    END_SEARCH = 373,              /* END_SEARCH  */
    INSPECT = 374,                 /* INSPECT  */
    TALLYING = 375,                /* TALLYING  */
    CHARACTERS = 376,              /* CHARACTERS  */
    ALL = 377,                     /* ALL  */
    BEFORE = 378,                  /* BEFORE  */
    AFTER = 379,                   /* AFTER  */
    INITIAL = 380,                 /* INITIAL  */
    LEADING = 381,                 /* LEADING  */
    REPLACING = 382,               /* REPLACING  */
    FIRST = 383,                   /* FIRST  */
    CONVERTING = 384,              /* CONVERTING  */
    OPEN = 385,                    /* OPEN  */
    INPUT = 386,                   /* INPUT  */
    OUTPUT = 387,                  /* OUTPUT  */
    EXTEND = 388,                  /* EXTEND  */
    IO = 389,                      /* IO  */
    CLOSE = 390,                   /* CLOSE  */
    WRITE = 391,                   /* WRITE  */
    READ = 392,                    /* READ  */
    REWRITE = 393,                 /* REWRITE  */
    ORGANIZATION = 394,            /* ORGANIZATION  */
    ACCESS = 395,                  /* ACCESS  */
    MODE = 396,                    /* MODE  */
    DYNAMIC = 397,                 /* DYNAMIC  */
    RECORD = 398,                  /* RECORD  */
    KEY = 399,                     /* KEY  */
    ALTERNATE = 400,               /* ALTERNATE  */
    STATUS = 401,                  /* STATUS  */
    IS = 402,                      /* IS  */
    BLOCK = 403,                   /* BLOCK  */
    CONTAINS = 404,                /* CONTAINS  */
    RECORDS = 405,                 /* RECORDS  */
    START = 406,                   /* START  */
    INVALID = 407,                 /* INVALID  */
    NOT = 408,                     /* NOT  */
    WITH = 409,                    /* WITH  */
    NO = 410,                      /* NO  */
    ADVANCING = 411,               /* ADVANCING  */
    EVALUATE = 412,                /* EVALUATE  */
    OTHER = 413,                   /* OTHER  */
    END_EVALUATE = 414,            /* END_EVALUATE  */
    TRUE_KW = 415,                 /* TRUE_KW  */
    FALSE_KW = 416,                /* FALSE_KW  */
    ASCENDING = 417,               /* ASCENDING  */
    DESCENDING = 418,              /* DESCENDING  */
    DUPLICATES = 419,              /* DUPLICATES  */
    ALTER = 420,                   /* ALTER  */
    PROCEED = 421,                 /* PROCEED  */
    UNSTRING = 422,                /* UNSTRING  */
    DELIMITED = 423,               /* DELIMITED  */
    END_UNSTRING = 424,            /* END_UNSTRING  */
    CRT = 425,                     /* CRT  */
    CURSOR = 426,                  /* CURSOR  */
    END_WRITE = 427,               /* END_WRITE  */
    END_START = 428,               /* END_START  */
    CORRESPONDING = 429,           /* CORRESPONDING  */
    SD = 430,                      /* SD  */
    SORT = 431,                    /* SORT  */
    BLANK = 432,                   /* BLANK  */
    NOT_EXC_AT = 433,              /* NOT_EXC_AT  */
    NOT_EXC_SIZE = 434,            /* NOT_EXC_SIZE  */
    NOT_EXC_INVALID = 435,         /* NOT_EXC_INVALID  */
    IF_WITHOUT_ELSE = 436          /* IF_WITHOUT_ELSE  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{
#line 109 "parser/parser.y"

    int ival;
    float fval;
    char *sval;

#line 251 "parser/parser.tab.h"

};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;


int yyparse (void);


#endif /* !YY_YY_PARSER_PARSER_TAB_H_INCLUDED  */
