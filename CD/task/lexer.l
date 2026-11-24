%{
#include "parser.tab.h"
#include <string.h>
%}

%%

"union"     return UNION;
"int"       return INT;
"char"      return CHAR;
"return"    return RETURN;
"main"      return MAIN;

[0-9]+     return NUMBER;

[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.str = strdup(yytext);
    return ID;
}

"{"         return LBRACE;
"}"         return RBRACE;
"("         return LPAREN;
")"         return RPAREN;
"["         return LBRACKET;
"]"         return RBRACKET;
";"         return SEMICOLON;

[ \t\r\n]+  ;
.           return INVALID;

%%

int yywrap() {
    return 1;
}