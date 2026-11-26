#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"

Node* createNode(char *val) 
{
    Node* n = (Node*)malloc(sizeof(Node));
    strcpy(n->value, val);
    n->left = n->right = NULL;
    return n;
}

void printPostorder(Node *root) 
{
    if (!root) return;
    printPostorder(root->left);
    printPostorder(root->right);
    printf("%s ", root->value);
}