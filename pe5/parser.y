%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"

void yyerror(const char *s);
int yylex();
%}

%union {
    char* str;
    Node* node;
}

%token <str> ID
%token PLUS MUL

%type <node> expr term factor

%%

input:
    expr {
        printf("Postorder: ");
        printPostorder($1);
        printf("\n");
    }
;

expr:
      expr PLUS term {
            $$ = createNode("+");
            $$->left = $1;
            $$->right = $3;
        }
    | term {
            $$ = $1;
        }
;

term:
      term MUL factor {
            $$ = createNode("*");
            $$->left = $1;
            $$->right = $3;
        }
    | factor {
            $$ = $1;
        }
;

factor:
      ID {
            $$ = createNode($1);
        }
;

%%

void yyerror(const char *s) {
    printf("Invalid Expression\n");
}

int main() {
    printf("Enter expression:\n");
    yyparse();
    return 0;
}