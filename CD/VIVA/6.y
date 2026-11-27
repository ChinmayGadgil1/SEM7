%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void yyerror(char *s);
int yylex(void);
void Gen(char *val);

char temp[100];
%}

%union {
    char *str;
}

%token <str> ID
%token INT FLOAT CHAR SC NL COMMA

%%

s1 : s1 s NL        { printf("Valid\n"); }
   | s1 NL          { }
   |               { }
   ;

s  : INT V1
   | FLOAT V2
   | CHAR V3
   ;

V1 : ID SC          { sprintf(temp, "\n%s\tint\t%lu", $1, sizeof(int)); Gen(temp); }
   | ID COMMA V1    { sprintf(temp, "\n%s\tint\t%lu", $1, sizeof(int)); Gen(temp); }
   ;

V2 : ID SC          { sprintf(temp, "\n%s\tfloat\t%lu", $1, sizeof(float)); Gen(temp); }
   | ID COMMA V2    { sprintf(temp, "\n%s\tfloat\t%lu", $1, sizeof(float)); Gen(temp); }
   ;

V3 : ID SC          { sprintf(temp, "\n%s\tchar\t%lu", $1, sizeof(char)); Gen(temp); }
   | ID COMMA V3    { sprintf(temp, "\n%s\tchar\t%lu", $1, sizeof(char)); Gen(temp); }
   ;

%%

void yyerror(char *s) {
    printf("Error\n");
}

void Gen(char *val) {
    FILE *fo = fopen("output.txt", "a");
    if (fo) {
        fputs(val, fo);
        fclose(fo);
    }
    printf("%s\n", val);
}

int main(void) {
    printf("Enter declaration statements (e.g. int a, b;):\n");
    yyparse();
    return 0;
}