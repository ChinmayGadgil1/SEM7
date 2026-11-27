
%{
#include <stdio.h>
%}

%%
[+-]?[0-9]+                  { printf("Integer number\n"); }
[+-]?([0-9]+\.[0-9]*|\.[0-9]+)  { printf("Real number\n"); }
[A-Za-z]+                    { printf("Word\n"); }
[ \t\n\r]+                     ;
.                            { printf("Invalid input\n"); }
%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter input: ");
    yylex();
    return 0;
}
