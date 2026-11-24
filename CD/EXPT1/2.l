
%{
#include <stdio.h>
#include <stdlib.h>
%}

%%
[0-9]+    {
              int n = atoi(yytext);
              printf("Hexadecimal = %X\n", n);
          }
[ \t\n]+  ;
.         { printf("Invalid input\n"); }
%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter a decimal number: ");
    yylex();
    return 0;
}
