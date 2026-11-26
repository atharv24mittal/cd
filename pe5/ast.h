#ifndef AST_H
#define AST_H

typedef struct node {
    char value[10];
    struct node *left, *right;
} Node;

Node* createNode(char *val);
void printPostorder(Node *root);

#endif