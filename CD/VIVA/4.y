%{
#include <stdio.h>
#include <string.h>

int yylex(void);
void yyerror(char *);
extern FILE *yyin;
%}

%union {
    char *string_value;
}

%token <string_value> ID
%token <string_value> Rel

%token INT FLOAT While End

%type <string_value> Exp

%left '+' '-'
%right '='

%%

program : 
       | program S
       ;

S : While C '\n' Body End While
    { printf("Valid While Statement\n"); }
  ;

C : ID Rel ID
  ;

Body : 
     | Exp '\n' Body
     ;

Exp : ID '=' Exp
    | Exp '+' Exp
    | Exp '-' Exp
    | ID
    ;

%%

int yywrap()
{
    return 1;
}

void yyerror(char *s)
{
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main(int argc, char **argv)
{
    if (argc < 2)
    {
        printf("Usage: %s <input_file>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");

    if (!yyin)
    {
        perror("File opening failed");
        return 1;
    }

    yyparse();

    fclose(yyin);
    return 0;
}
