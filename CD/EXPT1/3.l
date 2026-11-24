
%{
#include <stdio.h>
#include <string.h>

char source[10000];
int pos = 0;
int line = 1;
int start = 1;
%}

%%
\n {
       source[pos++] = '\n';
   }

.  {
       source[pos++] = yytext[0];
   }
%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter source code (Ctrl+D to finish):\n");
    yylex();

    printf("\nNumbered source code:\n");

    for (int i = 0; i < pos; i++) {
        if (start) {
            printf("%d: ", line++);
            start = 0;
        }

        putchar(source[i]);

        if (source[i] == '\n')
            start = 1;
    }

    if (pos > 0 && source[pos - 1] != '\n')
        putchar('\n');

    return 0;
}
