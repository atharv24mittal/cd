%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbol_table.h"

char yylval_str[50];
int yylval_num;
int line_no = 1;
%}

digit   [0-9]
letter  [a-zA-Z]

%%

"int"      { strcpy(yylval_str, "int"); return 1; }
"float"    { strcpy(yylval_str, "float"); return 1; }

{letter}({letter}|{digit})* {
    strcpy(yylval_str, yytext);
    return 2;
}

{digit}+ {
    yylval_num = atoi(yytext);
    return 3;
}

";"    { return 4; }
"="    { return 5; }
"+"    { return 6; }
"*"    { return 7; }
","    { return 8; }
\n { line_no++; }

[ \t]   ;

. ;

%%

int yywrap() {
    return 1;
}