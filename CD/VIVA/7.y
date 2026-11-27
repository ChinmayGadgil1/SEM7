%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void yyerror(char *s);
int yylex(void);
void Gen(char *val);

char buffer[500];
int temp_count = 1;

char* new_temp() {
    char *t = (char*)malloc(10);
    sprintf(t, "t%d", temp_count++);
    return t;
}
%}

%union {
    struct {
        char *code;
        char *addr;
    } expr;
    char *string_value;
}

%token <string_value> ID OP
%token IF ob1 cb1 ob2 cb2 EQ SC
%type <expr> exp
%type <string_value> COND s stmt program

%left '+' '-'
%left '*'

%%

program : program s
        | s
        ;

s : IF ob1 COND cb1 ob2 stmt cb2 {
        char *final_code = (char*)malloc(1000);
        sprintf(final_code, "\tif(%s) goto L1\n\tgoto L2\nL1:\n%sL2:\n", $3, $6 ? $6 : "");
        Gen(final_code);
        $$ = final_code;
    }
  ;

stmt : s
        { $$ = $1; }
     | ID EQ exp SC stmt
        {
            char *res = (char*)malloc(1000);
            sprintf(res, "%s\t%s=%s\n%s", 
                    $3.code ? $3.code : "", 
                    $1, 
                    $3.addr, 
                    $5 ? $5 : "");
            $$ = res;
        }
     | /* empty */
        { $$ = strdup(""); }
     ;

exp : exp '+' exp
        {
            char *t = new_temp();
            char *code = (char*)malloc(500);
            sprintf(code, "%s%s\t%s=%s+%s\n", 
                    $1.code ? $1.code : "", 
                    $3.code ? $3.code : "", 
                    t, $1.addr, $3.addr);
            $$.code = code;
            $$.addr = t;
        }
    | exp '-' exp
        {
            char *t = new_temp();
            char *code = (char*)malloc(500);
            sprintf(code, "%s%s\t%s=%s-%s\n", 
                    $1.code ? $1.code : "", 
                    $3.code ? $3.code : "", 
                    t, $1.addr, $3.addr);
            $$.code = code;
            $$.addr = t;
        }
    | exp '*' exp
        {
            char *t = new_temp();
            char *code = (char*)malloc(500);
            sprintf(code, "%s%s\t%s=%s*%s\n", 
                    $1.code ? $1.code : "", 
                    $3.code ? $3.code : "", 
                    t, $1.addr, $3.addr);
            $$.code = code;
            $$.addr = t;
        }
    | ID
        {
            $$.code = strdup("");
            $$.addr = $1;
        }
    ;

COND : ID OP ID
        {
            char *c = (char*)malloc(50);
            sprintf(c, "%s %s %s", $1, $2, $3);
            $$ = c;
        }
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
    fprintf(stderr, "Error: %s\n", s);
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
        printf("Enter if statement (e.g. if(a<b){c=d+e;}):\n");
    }
    yyparse();
    return 0;
}
