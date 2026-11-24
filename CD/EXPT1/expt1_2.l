%{
#include <stdio.h>
%}

%%
[0-9][a-zA-Z0-9_]*       printf("Invalid identifier: %s\n", yytext);
[a-zA-Z_][a-zA-Z0-9_]*   printf("Identifier: %s\n", yytext);
[ \t\n]+                 ;
.                        printf("Not an identifier: %s\n", yytext);
%%

int main()
{
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}