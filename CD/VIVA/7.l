%{
#include "y.tab.h"
#include <stdio.h>
#include <string.h>
void yyerror(char *);
%}

%%
"if"                            { return IF; }
"("                             { return ob1; }
")"                             { return cb1; }
"{"                             { return ob2; }
"}"                             { return cb2; }
";"                             { return SC; }
[ \t\r\n]+                      { /* ignore whitespace and newlines */ }
[-+*]                           { return *yytext; }
"="                             { return EQ; }
[a-zA-Z_][a-zA-Z0-9_]*          { yylval.string_value = strdup(yytext); return ID; }
">"|"<"|">="|"<="|"!="|"=="     { yylval.string_value = strdup(yytext); return OP; }
.                               { return *yytext; }
%%

int yywrap(void) {
    return 1;
}
