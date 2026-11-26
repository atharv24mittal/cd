#ifndef YY_YY_PARSER_TAB_H_INCLUDED
#define YY_YY_PARSER_TAB_H_INCLUDED

#define ID 258
#define PLUS 259
#define MUL 260

typedef union {
    char* str;
    struct node* node;
} YYSTYPE;

extern YYSTYPE yylval;

#endif