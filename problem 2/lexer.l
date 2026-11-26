%{
#include "parser.tab.h"
#include <stdio.h>
#include <stdlib.h>

int line = 1;
%}

%option noyywrap

DIGIT   [0-9]
ID      [a-zA-Z_][a-zA-Z0-9_]*

%%

"int"       { return INT; }
"float"     { return FLOAT; }
"char"      { return CHAR; }
"double"    { return DOUBLE; }

"if"        { return IF; }
"else"      { return ELSE; }
"do"        { return DO; }
"while"     { return WHILE; }
"for"       { return FOR; }
"switch"    { return SWITCH; }
"case"      { return CASE; }
"default"   { return DEFAULT; }
"break"     { return BREAK; }

{DIGIT}+    { yylval.num = atoi(yytext); return NUM; }
{ID}        { return ID; }

"=="        { return RELOP; }
"!="        { return RELOP; }
"<="        { return RELOP; }
">="        { return RELOP; }
"<"         { return RELOP; }
">"         { return RELOP; }

"&&"        { return LOGICOP; }
"||"        { return LOGICOP; }

"+"         { return ARITHOP; }
"-"         { return ARITHOP; }
"*"         { return ARITHOP; }
"/"         { return ARITHOP; }
"%"         { return ARITHOP; }

"="         { return '='; }
";"         { return ';'; }
","         { return ','; }
"("         { return '('; }
")"         { return ')'; }
"{"         { return '{'; }
"}"         { return '}'; }
"["         { return '['; }
"]"         { return ']'; }
":"         { return ':'; }

[ \t\r]+    ;
\n          { line++; }

. { printf("Unknown token %s at line %d\n", yytext, line); }

%%