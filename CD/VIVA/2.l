%{
#include <stdio.h>
int count1 = 0, count2 = 0;
%}

digit [0-9]
alpha [a-zA-Z_]

%%
{alpha}({alpha}|{digit})*    { count1++; }
({digit})+                   { count2++; }
[ \t\n]+                     { /* ignore whitespace */ }
.                            { /* ignore other characters */ }
%%

int yywrap(void) {
    return 1;
}

int main(int argc, char* argv[]) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            printf("Error opening file %s\n", argv[1]);
            return 1;
        }
    } else {
        printf("Enter input (Ctrl+D / Ctrl+Z to end):\n");
    }
    yylex();
    printf("Number of Identifier=%d,Number of Numeric=%d\n", count1, count2);
    return 0;
}
