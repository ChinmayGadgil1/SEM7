%{
#include "y.tab.h"
#include <string.h>
void yyerror(char *);
%}

%%

[ \t\r]+                    /* ignore whitespace */

"while"                     { return While; }
"End"                       { return End; }

"<"|">"|"<="|">="|"=="|"!=" {
                                yylval.string_value = strdup(yytext);
                                return Rel;
                            }

[-=+*\n,;]                  { return *yytext; }

"int"                       { return INT; }
"float"                     { return FLOAT; }

[a-zA-Z_][a-zA-Z0-9_]*      {
                                yylval.string_value = strdup(yytext);
                                return ID;
                            }

.                           { yyerror("Invalid Tokens"); }

%%
