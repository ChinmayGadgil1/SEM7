%{
#include <stdio.h>
#include <string.h>

int yylex();
void yyerror(const char *s);

char *declared_union_name;
%}

%union {
    char *str;
}

%token UNION INT CHAR RETURN MAIN NUMBER
%token LBRACE RBRACE LPAREN RPAREN
%token LBRACKET RBRACKET SEMICOLON INVALID

%token <str> ID

%%

program
    : union_decl main_func
      {
          printf("Syntax is valid!\n");
      }
    ;

union_decl
    : UNION ID
      {
          declared_union_name = strdup($2);
      }
      LBRACE members RBRACE SEMICOLON
    ;

members
    : member
    | members member
    ;

member
    : INT ID SEMICOLON
    | CHAR ID SEMICOLON
    | CHAR ID LBRACKET NUMBER RBRACKET SEMICOLON
    ;

main_func
    : INT MAIN LPAREN RPAREN LBRACE
      UNION ID
      {
           if (strcmp($7, declared_union_name) != 0)
          {
              printf("Error: Union name '%s' was not declared.\n", $7);
              YYABORT;
          }
      }
      ID SEMICOLON
      RETURN NUMBER SEMICOLON
      RBRACE
    ;

%%

void yyerror(const char *s)
{
    printf("Syntax error!\n");
}

int main()
{
    printf("Parsing the input program...\n");
    yyparse();
    return 0;
}