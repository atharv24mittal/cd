#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"

Node* createNode(char *val) {
    Node* newNode = (Node*)malloc(sizeof(Node));
    strcpy(newNode->value, val);
    newNode->left = newNode->right = NULL;
    return newNode;
}

void printPostorder(Node *root) {
    if (root == NULL) return;

    printPostorder(root->left);
    printPostorder(root->right);
    printf("%s ", root->value);
}