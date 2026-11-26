#include <stdio.h>
#include <string.h>
#include "symbol_table.h"

extern int yylex();
extern char yylval_str[50];
extern int yylval_num;
extern int line_no;

int main() {
    printf("Enter code:\n");

    char var[50];

    while (1) {
        int token = yylex();
        if (token == 0) break;

        // 🔹 DECLARATION
        if (token == 1) { // type
            char type[20];
            strcpy(type, yylval_str);

            yylex(); // ID
            strcpy(var, yylval_str);

            insert(var, type, "variable", "auto",
                   (strcmp(type, "int") == 0) ? 4 : 8,
                   0, line_no);
        }

        // 🔹 ASSIGNMENT
        if (token == 2) { // ID
            strcpy(var, yylval_str);

            if (yylex() == 5) { // '='

                int values[100], vtop = -1;
                char ops[100]; int otop = -1;

                while (1) {
                    int t = yylex();

                    if (t == 3) { // NUM
                        values[++vtop] = yylval_num;
                    }
                    else if (t == 2) { // ID
                        int idx = lookup(yylval_str);
                        if (idx == -1) {
                            printf("Error: %s not declared (line %d)\n", yylval_str, line_no);
                            return 0;
                        }
                        values[++vtop] = table[idx].value;
                    }
                    else if (t == 6 || t == 7) { // + or *
                        // precedence handling (* before +)
                        while (otop >= 0 && ops[otop] == '*' && t == 6) {
                            int b = values[vtop--];
                            int a = values[vtop--];
                            values[++vtop] = a * b;
                            otop--;
                        }
                        ops[++otop] = (t == 6) ? '+' : '*';
                    }
                    else if (t == 4 || t == 8) { // ';' or ','
                        break;
                    }
                }

                // final evaluation
                while (otop >= 0) {
                    int b = values[vtop--];
                    int a = values[vtop--];

                    if (ops[otop] == '+')
                        values[++vtop] = a + b;
                    else
                        values[++vtop] = a * b;

                    otop--;
                }

                int result = values[vtop];

                int idx = lookup(var);
                if (idx == -1) {
                    printf("Error: %s not declared (line %d)\n", var, line_no);
                } else {
                    //TYPE CHECKING
                    if (strcmp(table[idx].type, "int") != 0) {
                        printf("Type warning at line %d: assigning int expression to %s\n", line_no, var);
                    }

                    table[idx].value = result;
                }
            }
        }
    }

    display();
    return 0;
}