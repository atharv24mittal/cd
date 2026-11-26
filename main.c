#include <stdio.h>

extern int yylex();
extern FILE *yyin;

int main() {
    yyin = fopen("Input.c", "r");  // read file

    if (!yyin) {
        printf("Error opening file\n");
        return 1;
    }

    printf("----- LEXICAL ANALYSIS OUTPUT -----\n\n");
    yylex();

    return 0;
}