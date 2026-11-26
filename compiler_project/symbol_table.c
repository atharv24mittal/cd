#include <stdio.h>
#include <string.h>
#include "symbol_table.h"

Symbol table[MAX];
int count = 0;

int lookup(char *name) {
    for (int i = 0; i < count; i++) {
        if (strcmp(table[i].name, name) == 0)
            return i;
    }
    return -1;
}

void insert(char *name, char *type, char *kind, char *storage, int size, int scope, int line) {
    if (lookup(name) != -1) {
        printf("Error: Redeclaration of variable %s at line %d\n", name, line);
        return;
    }

    strcpy(table[count].name, name);
    strcpy(table[count].type, type);
    strcpy(table[count].kind, kind);
    strcpy(table[count].storage, storage);
    table[count].size = size;
    table[count].scope = scope;
    table[count].line = line;
    table[count].value = 0;
    count++;
}

void display() {
    printf("\nSYMBOL TABLE:\n");
    printf("Name\tType\tKind\tStorage\tSize\tScope\tLine\tValue\n");

    for (int i = 0; i < count; i++) {
        printf("%s\t%s\t%s\t%s\t%d\t%d\t%d\t%d\n",
            table[i].name,
            table[i].type,
            table[i].kind,
            table[i].storage,
            table[i].size,
            table[i].scope,
            table[i].line,
            table[i].value);
    }
}