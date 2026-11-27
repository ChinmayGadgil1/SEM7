#!/bin/bash
set -e

echo "=== Building 1.out (Lex token validation) ==="
lex 1.l
gcc lex.yy.c -o 1.out

echo "=== Building 2.out (Lex token counting) ==="
lex 2.l
gcc lex.yy.c -o 2.out

echo "=== Building 3.out (Syntax analyzer for declarations) ==="
yacc -d 3.y
lex 3.l
gcc y.tab.c lex.yy.c -o 3.out

echo "=== Building 4.out (Syntax analyzer for while statement) ==="
yacc -d 4.y
lex 4.l
gcc y.tab.c lex.yy.c -o 4.out

echo "=== Building 5.out (Arithmetic calculator / semantic analyzer) ==="
yacc -d 5.y
lex 5.l
gcc y.tab.c lex.yy.c -o 5.out

echo "=== Building 6.out (Symbol table / type & size generation) ==="
yacc -d 6.y
lex 6.l
gcc y.tab.c lex.yy.c -o 6.out

echo "=== Building 7.out (Intermediate code generation for if) ==="
yacc -d 7.y
lex 7.l
gcc y.tab.c lex.yy.c -o 7.out

echo "=== Building 8.out (Code optimization / CSE quadruples) ==="
yacc -d 8.y
lex 8.l
gcc y.tab.c lex.yy.c -o 8.out

echo "=== Building 9.out (Target code / assembly generation) ==="
yacc -d 9.y
lex 9.l
gcc y.tab.c lex.yy.c -o 9.out

# Clean up intermediate files
rm -f lex.yy.c y.tab.c y.tab.h

echo "=========================================="
echo "All executables built successfully:"
ls -lh *.out
