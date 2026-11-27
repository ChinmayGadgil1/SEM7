%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void yyerror(char *s);
int yylex(void);
void Gen(char *val);

char temp[100], temp2[200];
int temp_count = 1;

char* new_temp() {
    char *t = (char*)malloc(10);
    sprintf(t, "t%d", temp_count++);
    return t;
}
%}

%union {
    char *string_value;
}

%type <string_value> exp exp1
%token <string_value> ID INTEGER

%left '+' '-'
%left '*'

%%

stmt : stmt line
     | /* empty */
     ;

line : exp1 '\n'
     | exp1 ';' '\n'
     | '\n'
     ;

exp1 : ID '=' exp           {
         sprintf(temp2, "\n%s=%s\n\tmov A, %s\n\tmov %s, A\n", $1, $3, $3, $1);
         Gen(temp2);
         $$ = $1;
     }
     ;

exp  : exp '+' exp          {
         char *t = new_temp();
         sprintf(temp2, "\n%s=%s+%s\n\tmov A, %s\n\tadd A, %s\n\tmov %s, A\n", t, $1, $3, $1, $3, t);
         Gen(temp2);
         $$ = t;
     }
     | exp '-' exp          {
         char *t = new_temp();
         sprintf(temp2, "\n%s=%s-%s\n\tmov A, %s\n\tsub A, %s\n\tmov %s, A\n", t, $1, $3, $1, $3, t);
         Gen(temp2);
         $$ = t;
     }
     | exp '*' exp          {
         char *t = new_temp();
         sprintf(temp2, "\n%s=%s*%s\n\tmov A, %s\n\tmul A, %s\n\tmov %s, A\n", t, $1, $3, $1, $3, t);
         Gen(temp2);
         $$ = t;
     }
     | ID                   { $$ = $1; }
     | INTEGER              { $$ = $1; }
     ;

%%

void Gen(char *val) {
    FILE *f = fopen("output.txt", "a");
    if (f) {
        fputs(val, f);
        fclose(f);
    }
    printf("%s", val);
}

void yyerror(char *s) {
    fprintf(stderr, "%s\n", s);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        extern FILE *yyin;
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            printf("Error opening file %s\n", argv[1]);
            return 1;
        }
    } else {
        printf("Enter expression (e.g. a=b+c):\n");
    }
    yyparse();
    return 0;
}
