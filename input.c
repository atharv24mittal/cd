#include <stdio.h>

int main() {
    int a = 10;
    float b = 20.5;
    double d = 100.25;
    char c = 'x';

    if(a < b && b != d) {
        printf("Hello Compiler Design");
    } else {
        printf("Learning Lexical Analysis");
    }

    for(int i = 0; i < 5; i++) {
        a = a + i;
    }

    return 0;
}
