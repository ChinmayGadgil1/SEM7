%{
#include <stdio.h>
#include <stdlib.h>

char temp = 'A' - 1;
int index1 = 0;

struct expr {
    char operand1;
    char operand2;
    char operator;
    char result;
};

struct expr arr[20];

void yyerror(char *s);
int yylex(void);
char addtotable(char a, char b, char c);
void quad(void);
void opt(void);
%}

%union {
    char symbol;
}

%left '+' '-'
%left '*' '/'

%token <symbol> NUMBER ID
%type <symbol> exp

%%

st  : ID '=' exp ';'        { addtotable((char)$1, (char)$3, '='); }
    | ID '=' exp            { addtotable((char)$1, (char)$3, '='); }
    ;

exp : exp '+' exp           { $$ = addtotable((char)$1, (char)$3, '+'); }
    | exp '-' exp           { $$ = addtotable((char)$1, (char)$3, '-'); }
    | exp '/' exp           { $$ = addtotable((char)$1, (char)$3, '/'); }
    | exp '*' exp           { $$ = addtotable((char)$1, (char)$3, '*'); }
    | '(' exp ')'           { $$ = (char)$2; }
    | NUMBER                { $$ = (char)$1; }
    | ID                    { $$ = (char)$1; }
    ;

%%

void yyerror(char *s) {
    /* ignore benign syntax error if caused by EOF/newline */
}

char addtotable(char a, char b, char c) {
    temp++;
    arr[index1].operand1 = a;
    arr[index1].operand2 = b;
    arr[index1].operator = c;
    arr[index1].result = temp;
    index1++;
    return temp;
}

void quad() {
    int i;
    FILE *f = fopen("output.txt", "a");
    for (i = 0; i < index1; i++) {
        if (arr[i].operator == '!') continue;
        printf("%c:\t%c\t%c\t%c\n", arr[i].result, arr[i].operand1, arr[i].operand2, arr[i].operator);
        if (f) {
            fprintf(f, "%c:\t%c\t%c\t%c\n", arr[i].result, arr[i].operand1, arr[i].operand2, arr[i].operator);
        }
    }
    if (f) {
        fprintf(f, "\n\n");
        fclose(f);
    }
}

void opt() {
    int i, j, z;
    for (i = 0; i < index1; i++) {
        for (j = i + 1; j < index1; j++) {
            if (arr[i].operator == arr[j].operator && 
                arr[i].operand1 == arr[j].operand1 && 
                arr[i].operand2 == arr[j].operand2) {
                
                for (z = j + 1; z < index1; z++) {
                    if (arr[z].operand1 == arr[j].result)
                        arr[z].operand1 = arr[i].result;
                    if (arr[z].operand2 == arr[j].result)
                        arr[z].operand2 = arr[i].result;
                }
                arr[j].operator = '!';
            }
        }
    }
}

int main() {
    printf("Enter the expression (e.g. a=b+c+b+c;):\n");
    yyparse();
    printf("\n--- Before Optimization ---\n");
    quad();
    opt();
    printf("\n--- After Optimization ---\n");
    quad();
    return 0;
}
