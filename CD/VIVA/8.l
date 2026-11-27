%{
#include "y.tab.h"
#include <stdio.h>
%}

%%
[0-9]+          { yylval.symbol = (char)yytext[0]; return NUMBER; }
[a-zA-Z]+       { yylval.symbol = (char)yytext[0]; return ID; }
\n              { return 0; }
[ \t\r]+        { /* ignore whitespace */ }
.               { return yytext[0]; }
%%

int yywrap(void) {
    return 1;
}
