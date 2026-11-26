%{
#include <stdio.h>
#include <stdlib.h>
#include "symbol_table.h"

void yyerror(const char *s);
int yylex();

int scope = 0;
%}

%union {
    int num;
    char *str;
}

%token <str> ID
%token <num> NUM
%token INT FLOAT CHAR DOUBLE

%type <num> expr

%%

program:
    program statement
    | 
    ;

statement:
    declaration ';'
    | assignment ';'
    ;

declaration:
    type ID {
        insert($2, "int", "variable", 4, scope);
    }
    ;

type:
    INT
    | FLOAT
    | CHAR
    | DOUBLE
    ;

assignment:
    ID '=' expr {
        int idx = lookup($1);
        if (idx == -1) {
            printf("Error: Variable %s not declared\n", $1);
        } else {
            table[idx].value = $3;
        }
    }
    ;

expr:
    expr '+' expr { $$ = $1 + $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | NUM { $$ = $1; }
    ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter input:\n");
    yyparse();
    display();
    return 0;
}