#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"
#include "parser.tab.h"

extern int yylex();
void yyerror(const char *s);

Node* root;

Node* makeNode(char* val, Node* l, Node* r) {
    Node* n = createNode(val);
    n->left = l;
    n->right = r;
    return n;
}

Node* parseExpr();

Node* parseFactor() {
    if (yylval.str) {
        Node* n = createNode(yylval.str);
        yylex();
        return n;
    }
    return NULL;
}

Node* parseTerm() {
    Node* left = parseFactor();
    while (1) {
        int tok = yylex();
        if (tok == MUL) {
            yylex();
            Node* right = parseFactor();
            left = makeNode("*", left, right);
        } else {
            break;
        }
    }
    return left;
}

Node* parseExpr() {
    Node* left = parseTerm();
    while (1) {
        int tok = yylex();
        if (tok == PLUS) {
            yylex();
            Node* right = parseTerm();
            left = makeNode("+", left, right);
        } else {
            break;
        }
    }
    return left;
}

int yyparse() {
    root = parseExpr();
    printf("Postorder: ");
    printPostorder(root);
    printf("\n");
    return 0;
}

void yyerror(const char *s) {
    printf("Invalid Expression\n");
}

int main() {
    printf("Enter expression:\n");
    yyparse();
    return 0;
}