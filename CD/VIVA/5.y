%{
#include <stdlib.h>
#include <stdio.h>

int yylex(void);
void yyerror(char*);
%}

%token ID NUM
%token FLOAT INT

%left '+' '-'
%left '*' '/'

%%

S : E '\n'             { printf("Value of Expression is = %d\n", $1); exit(0); }
  | E                  { printf("Value of Expression is = %d\n", $1); exit(0); }
  ;

E : E '+' E            { $$ = $1 + $3; }
  | E '-' E            { $$ = $1 - $3; }
  | E '*' E            { $$ = $1 * $3; }
  | E '/' E            { 
      if ($3 == 0) { 
          printf("Error: Division by zero\n"); 
          exit(1); 
      } 
      $$ = $1 / $3; 
    }
  | '(' E ')'          { $$ = $2; }
  | ID                 { $$ = $1; }
  | NUM                { $$ = $1; }
  ;

%%

void yyerror(char* s) {
    fprintf(stderr, "%s\n", s);
}

int main() {
    printf("Enter an arithmetic expression (e.g. 5+3*2):\n");
    yyparse();
    return 0;
}
