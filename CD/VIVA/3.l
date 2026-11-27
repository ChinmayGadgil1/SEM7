%{
#include "y.tab.h"
#include <stdio.h>
#include <stdlib.h>
void yyerror(char*);
%}

alpha [a-zA-Z_]
digit [0-9]

%%
"float"                     { return FLOAT; }
"int"                       { return INT; }
{alpha}({alpha}|{digit})*   { return ID; }
[,;\n]                      { return *yytext; }
[ \t]                       { ; }
.                           { yyerror("invalid character"); exit(0); }
%%

int yywrap(void) {
    return 1;
}

