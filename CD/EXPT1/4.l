
%{
#include <stdio.h>
#include <stdlib.h>

int sum = 0;
int count = 0;
%}

%%
[0-9]+ {
            sum += atoi(yytext);
            count++;
        }
[ \t\n]+ ;
.       { printf("Invalid input\n"); }
%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter numbers separated by spaces:\n");
    yylex();

    if (count > 0)
        printf("Average = %.2f\n", (float)sum / count);
    else
        printf("No numbers entered\n");

    return 0;
}
