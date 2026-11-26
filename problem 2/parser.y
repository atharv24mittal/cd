%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern int line;
void yyerror(const char *s);
%}

%union {
    int num;
}

%token INT FLOAT CHAR DOUBLE
%token IF ELSE DO WHILE FOR SWITCH CASE DEFAULT BREAK
%token ID NUM
%token RELOP LOGICOP ARITHOP
%left LOGICOP
%left RELOP
%left ARITHOP
%right '='

%start program

%%

program:
        declarations statements
        { printf("Syntax valid.\n"); }
        ;

declarations:
        declarations declaration
        | /* empty */
        ;

declaration:
        type declarator_list ';'
        ;

type:
        INT | FLOAT | CHAR | DOUBLE
        ;

declarator_list:
        declarator
        | declarator_list ',' declarator
        ;

declarator:
        ID
        | ID '=' expression
        | ID array_dims
        | ID array_dims '=' expression
        ;

array_dims:
        array_dims '[' NUM ']'
        | '[' NUM ']'
        ;

statements:
        statements statement
        | /* empty */
        ;

statement:
        expression ';'
        | if_stmt
        | while_stmt
        | do_while_stmt
        | for_stmt
        | switch_stmt
        | block
        ;

block:
        '{' statements '}'
        ;

if_stmt:
        IF '(' expression ')' statement
        | IF '(' expression ')' statement ELSE statement
        ;

while_stmt:
        WHILE '(' expression ')' statement
        ;

do_while_stmt:
        DO statement WHILE '(' expression ')' ';'
        ;

for_stmt:
        FOR '(' expression_opt ';' expression_opt ';' expression_opt ')' statement
        ;

expression_opt:
        expression
        | /* empty */
        ;

switch_stmt:
        SWITCH '(' expression ')' '{' case_list '}'
        ;

case_list:
        case_list case_stmt
        | case_stmt
        ;

case_stmt:
        CASE NUM ':' statements
        | DEFAULT ':' statements
        ;

expression:
        ID
        | NUM
        | expression ARITHOP expression
        | expression RELOP expression
        | expression LOGICOP expression
        | ID '=' expression
        ;

%%

void yyerror(const char *s) {
    printf("Syntax error at line %d: %s\n", line, s);
}

int main() {
    yyparse();
    return 0;
}