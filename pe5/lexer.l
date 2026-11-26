%{
#include "parser.tab.h"
#include <string.h>
#include <stdlib.h>
%}

letter [a-zA-Z]

%%

{letter}+ {
    yylval.str = strdup(yytext);
    return ID;
}

"+" { return PLUS; }

"*" { return MUL; }

"\n" { return 0; }

[ \t]+ ;

. {
    // any invalid character
    printf("Invalid character: %s\n", yytext);
}

%%

int yywrap() {
    return 1;
}