%{
#include "y.tab.h"
#include <stdio.h>
#include <stdlib.h>
void yyerror(char*);
%}

alpha [a-zA-Z_]
digit [0-9]

%%
{alpha}({alpha}|{digit})*    { yylval = *yytext; return ID; }
{digit}+                     { yylval = atoi(yytext); return NUM; }
[,;\n]                       { return *yytext; }
[-+*/()]                     { return *yytext; }
[ \t\r]+                     { /* ignore whitespace */ }
.                            { yyerror("invalid character"); exit(0); }
%%

int yywrap(void) {
    return 1;
}
