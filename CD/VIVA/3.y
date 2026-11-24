%{
#include<stdlib.h>
#include<stdio.h>
int yylex(void);
void yyerror(char*);
%}


%token ID
%token FLOAT INT 

%%

S : D V         { printf("Valid statement\n");       }
  ;

D : INT 	{		} 
    | FLOAT     {		}
    ;

V : ID ';'  	{                }
  | ID ',' V 	{		}
  ;

%%

void yyerror(char* s)
{
	fprintf(stderr,"%s",s);
}

int main()
{
    while(1)
    {
        printf("\nEnter declaration: ");
        yyrestart(stdin);

        if(yyparse() == 0)
            continue;
        else
            continue;
    }

    return 0;
}