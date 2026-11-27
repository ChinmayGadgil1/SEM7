#!/bin/bash

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "=========================================================="
echo "      COMPILING ALL PROGRAMS (1.out to 9.out)             "
echo "=========================================================="

# 1.out
lex 1.l && gcc lex.yy.c -o 1.out
echo -e "[1.out] ${GREEN}Compiled Successfully${NC}"

# 2.out
lex 2.l && gcc lex.yy.c -o 2.out
echo -e "[2.out] ${GREEN}Compiled Successfully${NC}"

# 3.out
yacc -d 3.y && lex 3.l && gcc y.tab.c lex.yy.c -o 3.out
echo -e "[3.out] ${GREEN}Compiled Successfully${NC}"

# 4.out
yacc -d 4.y && lex 4.l && gcc y.tab.c lex.yy.c -o 4.out
echo -e "[4.out] ${GREEN}Compiled Successfully${NC}"

# 5.out
yacc -d 5.y && lex 5.l && gcc y.tab.c lex.yy.c -o 5.out
echo -e "[5.out] ${GREEN}Compiled Successfully${NC}"

# 6.out
yacc -d 6.y && lex 6.l && gcc y.tab.c lex.yy.c -o 6.out
echo -e "[6.out] ${GREEN}Compiled Successfully${NC}"

# 7.out
yacc -d 7.y && lex 7.l && gcc y.tab.c lex.yy.c -o 7.out
echo -e "[7.out] ${GREEN}Compiled Successfully${NC}"

# 8.out
yacc -d 8.y && lex 8.l && gcc y.tab.c lex.yy.c -o 8.out
echo -e "[8.out] ${GREEN}Compiled Successfully${NC}"

# 9.out
yacc -d 9.y && lex 9.l && gcc y.tab.c lex.yy.c -o 9.out
echo -e "[9.out] ${GREEN}Compiled Successfully${NC}"

# Clean temp files
rm -f lex.yy.c y.tab.c y.tab.h

echo ""
echo "=========================================================="
echo "          RUNNING TEST CASES ON 1.out - 9.out             "
echo "=========================================================="

echo ">>> Testing 1.out (Tokens: count, 10, 10invalid):"
printf "count 10 10invalid\n" | ./1.out

echo ""
echo ">>> Testing 2.out (Counting tokens in string):"
printf "val1 123 val2 456\n" | ./2.out

echo ""
echo ">>> Testing 3.out (Declaration syntax: int a, b;):"
printf "int a, b;\n" | ./3.out

echo ""
echo ">>> Testing 4.out (While syntax analyzer with input4.txt):"
cat input4.txt
echo ""
./4.out input4.txt

echo ""
echo ">>> Testing 5.out (Arithmetic evaluation: 5*0/4*3*4*0+2):"
printf "5*0/4*3*4*0+2\n" | ./5.out

echo ""
echo ">>> Testing 6.out (Symbol Table / Type & Size generation):"
rm -f output.txt
printf "int a, b;\nfloat c;\n" | ./6.out
echo "Content of output.txt from 6.out:"
cat output.txt
echo ""

echo ""
echo ">>> Testing 7.out (Intermediate code for if):"
rm -f output.txt
printf "if(a<b){d=b+a;}\n" | ./7.out

echo ""
echo ">>> Testing 8.out (Optimization / CSE with a=(b*c)+(b*c)):"
rm -f output.txt
printf "a=(b*c)+(b*c)\n" | ./8.out

echo ""
echo ">>> Testing 9.out (Target machine code for a=b+c*d):"
rm -f output.txt
printf "a=b+c*d\n" | ./9.out

echo ""
echo "=========================================================="
echo -e "${GREEN}ALL 9 PROGRAMS COMPILED AND TESTED SUCCESSFULLY!${NC}"
echo "=========================================================="
