%{
#include "y.tab.h"
#include <stdio.h>
#include <string.h>

void yyerror(char *);
%}

%%
[ \t]+                      { /* ignore whitespace */ }
[-+*\n;=()]                 { return *yytext; }
[a-zA-Z_][a-zA-Z0-9_]*      { yylval.string_value = strdup(yytext); return ID; }
[0-9]+                      { yylval.string_value = strdup(yytext); return INTEGER; }
.                           { return *yytext; }
%%

int yywrap(void) {
    return 1;
}
