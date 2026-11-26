%{
#include <stdio.h>
#include <string.h>
%}

DIGIT      [0-9]
LETTER     [a-zA-Z_]
ID         {LETTER}({LETTER}|{DIGIT})*
NUMBER     {DIGIT}+
FLOAT      {DIGIT}+\.{DIGIT}+
STRING     \"([^\\\"]|\\.)*\"
CHAR       \'([^\\\']|\\.)\'

%%

"int"|"float"|"double"|"char"|"if"|"else"|"for"|"while"|"do"|"break"|"continue"|"return"|"void"|"long"|"short"|"signed"|"unsigned"|"struct"|"union"|"typedef"|"static"|"const"|"sizeof"|"switch"|"case"|"default"|"enum"|"goto"|"volatile"|"register"|"extern" {
    printf("KEYWORD : %s\n", yytext);
}

{ID} {
    printf("IDENTIFIER : %s\n", yytext);
}

{FLOAT} {
    printf("FLOAT : %s\n", yytext);
}

{NUMBER} {
    printf("INTEGER : %s\n", yytext);
}

{STRING} {
    printf("STRING : %s\n", yytext);
}

{CHAR} {
    printf("CHAR : %s\n", yytext);
}

"=="|"!="|"<="|">="|"++"|"--"|"&&"|"||"|"+"|"-"|"*"|"/"|"%"|"="|"<"|">"|"!"|"&"|"|" {
    printf("OPERATOR : %s\n", yytext);
}

";"|","|"("|")"|"{"|"}"|"["|"]"|"." {
    printf("PUNCTUATOR : %s\n", yytext);
}

[ \t\n]+   { }

. {
    printf("UNKNOWN : %s\n", yytext);
}

%%

int yywrap() {
    return 1;
}
