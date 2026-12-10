#!/bin/bash

bison -Wall -d -o parser/parser.tab.c parser/parser.y || exit 1
gcc -Wall -Wextra -I. -Iparser lexer/lexer.c parser/parser.tab.c semantic/semantic.c codegen/codegen.c -o cobolc || exit 1

DIRS=("$@")
if [ ${#DIRS[@]} -eq 0 ]; then
    DIRS=("exemplos2")
fi

mkdir -p output
LOG="test_errors.log"
: > "$LOG"

PASS=0
FAIL=0
MARS_FAIL=0
HAS_MARS=0
[ -f "Mars4_5.jar" ] && HAS_MARS=1

while IFS= read -r -d '' file; do
    rel="${file#./}"
    out_name="${rel//\//_}"
    out_file="output/${out_name%.*}.asm"

    err_out=$(./cobolc "$file" "$out_file" 2>&1)
    if [ $? -ne 0 ]; then
        first_err=$(echo "$err_out" | head -n 1)
        echo "[FAIL]      $file -> $first_err"
        { echo "=== $file ==="; echo "$err_out"; echo ""; } >> "$LOG"
        FAIL=$((FAIL + 1))
        continue
    fi

    if [ $HAS_MARS -eq 1 ]; then
        mars_out=$(java -jar Mars4_5.jar a ae1 nc "$out_file" 2>&1)
        if [ $? -ne 0 ]; then
            echo "[MARS FAIL] $file"
            { echo "=== MARS: $file ==="; echo "$mars_out"; echo ""; } >> "$LOG"
            MARS_FAIL=$((MARS_FAIL + 1))
            continue
        fi
    fi

    echo "[PASS]      $file -> $out_file"
    PASS=$((PASS + 1))
done < <(find "${DIRS[@]}" -type f \( -iname "*.cbl" -o -iname "*.cob" \) -print0 | sort -z)

echo "----------------------------------------"
echo "Passed: $PASS | Compile Fail: $FAIL | MARS Fail: $MARS_FAIL"

if [ $FAIL -gt 0 ] || [ $MARS_FAIL -gt 0 ]; then
    echo "Detalhes salvos em: $LOG"
    exit 1
fi
exit 0