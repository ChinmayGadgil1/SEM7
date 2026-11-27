%{
#include <stdio.h>
#include <string.h>
#include "y.tab.h"
%}

%%
"int"       { return INT; }
"float"     { return FLOAT; }
"char"      { return CHAR; }
","         { return COMMA; }
";"         { return SC; }
[a-zA-Z]+   { yylval.str = strdup(yytext); return ID; }
\n          { return NL; }
[ \t\r]+    { /* ignore spaces/tabs */ }
.           { return *yytext; }
%%

int yywrap(void) {
    return 1;
}
