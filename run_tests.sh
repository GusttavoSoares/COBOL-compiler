#!/bin/bash

bison -Wall -d -o parser/parser.tab.c parser/parser.y || exit 1
gcc -Wall -o cobolc lexer/lexer.c parser/parser.tab.c semantic/semantic.c || exit 1

PASS=0
FAIL=0

for file in exemplos2/*.cbl; do
    ./cobolc "$file" > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo "[PASS] $file"
        PASS=$((PASS + 1))
    else
        echo "[FAIL] $file"
        ./cobolc "$file" 2>&1 | tail -n 5
        FAIL=$((FAIL + 1))
    fi
done

echo "------------------------"
echo "Passed: $PASS | Failed: $FAIL"
[ $FAIL -eq 0 ]