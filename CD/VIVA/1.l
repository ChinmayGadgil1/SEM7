%{
#include <stdio.h>
%}

digit [0-9]
alpha [a-zA-Z_]

%%
{digit}+{alpha}({alpha}|{digit})*   { printf("Invalid Identifier=%s\n", yytext); }
{alpha}({alpha}|{digit})*           { printf("Identifier=%s\n", yytext); }
{digit}+                            { printf("Number=%s\n", yytext); }
[ \t\n\r]+                          { /* ignore whitespace */ }
.                                   { printf("Unknown=%s\n", yytext); }
%%

int yywrap(void) {
    return 1;
}

int main(void) {
    printf("Enter input:\n");
    yylex();
    return 0;
}
