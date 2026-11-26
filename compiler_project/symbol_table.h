#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

#define MAX 100

typedef struct {
    char name[50];
    char type[20];
    char kind[20];
    char storage[20];
    int size;
    int scope;
    int line;
    int value;
} Symbol;

extern Symbol table[MAX];
extern int count;

void insert(char *name, char *type, char *kind, char *storage, int size, int scope, int line);
int lookup(char *name);
void display();

#endif