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
# define YYDEBUG 0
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
    FILE_CONTROL = 275,            /* FILE_CONTROL  */
    IO_CONTROL = 276,              /* IO_CONTROL  */
    SELECT = 277,                  /* SELECT  */
    ASSIGN = 278,                  /* ASSIGN  */
    PIC = 279,                     /* PIC  */
    PICTURE = 280,                 /* PICTURE  */
    VALUE = 281,                   /* VALUE  */
    VALUES = 282,                  /* VALUES  */
    DISPLAY = 283,                 /* DISPLAY  */
    ACCEPT = 284,                  /* ACCEPT  */
    MOVE = 285,                    /* MOVE  */
    TO = 286,                      /* TO  */
    PERFORM = 287,                 /* PERFORM  */
    VARYING = 288,                 /* VARYING  */
    FROM = 289,                    /* FROM  */
    BY = 290,                      /* BY  */
    UNTIL = 291,                   /* UNTIL  */
    TIMES = 292,                   /* TIMES  */
    END_PERFORM = 293,             /* END_PERFORM  */
    IF = 294,                      /* IF  */
    THEN = 295,                    /* THEN  */
    ELSE = 296,                    /* ELSE  */
    END_IF = 297,                  /* END_IF  */
    ADD = 298,                     /* ADD  */
    SUBTRACT = 299,                /* SUBTRACT  */
    MULTIPLY = 300,                /* MULTIPLY  */
    DIVIDE = 301,                  /* DIVIDE  */
    COMPUTE = 302,                 /* COMPUTE  */
    GIVING = 303,                  /* GIVING  */
    INTO = 304,                    /* INTO  */
    STOP = 305,                    /* STOP  */
    RUN = 306,                     /* RUN  */
    GOBACK = 307,                  /* GOBACK  */
    END = 308,                     /* END  */
    PROGRAM = 309,                 /* PROGRAM  */
    ZERO = 310,                    /* ZERO  */
    ZEROS = 311,                   /* ZEROS  */
    ZEROES = 312,                  /* ZEROES  */
    SPACE = 313,                   /* SPACE  */
    SPACES = 314,                  /* SPACES  */
    DOT = 315,                     /* DOT  */
    PLUS = 316,                    /* PLUS  */
    MINUS = 317,                   /* MINUS  */
    EQUAL = 318,                   /* EQUAL  */
    LESS = 319,                    /* LESS  */
    GREATERTHAN = 320,             /* GREATERTHAN  */
    EQUALORLESS = 321,             /* EQUALORLESS  */
    EQUALORGREATER = 322,          /* EQUALORGREATER  */
    LPARENTHESIS = 323,            /* LPARENTHESIS  */
    RPARENTHESIS = 324,            /* RPARENTHESIS  */
    IDENTIFIER = 325,              /* IDENTIFIER  */
    NUMERIC = 326,                 /* NUMERIC  */
    ALPHANUMERIC = 327             /* ALPHANUMERIC  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{
#line 13 "parser/parser.y"

    int ival;
    float fval;
    char *sval;

#line 142 "parser/parser.tab.h"

};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;


int yyparse (void);


#endif /* !YY_YY_PARSER_PARSER_TAB_H_INCLUDED  */
