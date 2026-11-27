%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(char* s);
%}

%token ID
%token FLOAT INT

%%
S : D V '\n'        { printf("Valid statement\n"); exit(0); }
  ;

D : INT
  | FLOAT
  ;

V : ID ';'
  | ID ',' V
  ;

%%

void yyerror(char* s) {
    fprintf(stderr, "%s\n", s);
}

int main() {
    printf("Enter declaration statement (e.g. int a, b;):\n");
    yyparse();
    return 0;
}
