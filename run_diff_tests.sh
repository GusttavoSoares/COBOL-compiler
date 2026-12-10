#!/bin/bash
# Differential testing: compares the output of the generated MIPS code (run in
# MARS) with the output of the same program compiled by GnuCOBOL (reference).
#
# Usage: ./run_diff_tests.sh [--loose] [-j N] [dir-or-file ...]   (default: exemplos2)
#
#   --loose  ignore number formatting: leading zeros ("042" == "42") and runs
#            of spaces. Use it to focus on logic errors rather than on how
#            DISPLAY pads numeric fields.
#   -j N     run N programs in parallel (default: number of CPUs)
#
# Input: if tests/inputs/<PROGRAM>.in exists (PROGRAM = file name without
# extension) it is fed to stdin of both runs; otherwise stdin is empty.
# Data files: everything in tests/data/<PROGRAM>/ is copied to the working
# directory of both runs before they start (input files for READ, etc.).
# Date/time: both runs see the same fixed clock (FIXED_DATE below).
# CALL: called programs (NAME.cbl/.cob next to the caller) are compiled as
# GnuCOBOL modules; cobolc already links them into the same .asm.
# Files: files the program leaves in its working directory are compared too;
# when they differ, their contents (cat -A) are appended to the outputs.
# Lines starting with "libcob:" (runtime error messages) are ignored on both
# sides, since their wording depends on the GnuCOBOL version.
# Results: tests/diff_results/<PROGRAM>.diff for each program that differs.

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT" || exit 1

LOOSE=0
JOBS=$(nproc 2>/dev/null || echo 4)
TARGETS=()
while [ $# -gt 0 ]; do
    case "$1" in
        --loose) LOOSE=1 ;;
        -j) shift; JOBS="$1" ;;
        *) TARGETS+=("$1") ;;
    esac
    shift
done
[ ${#TARGETS[@]} -eq 0 ] && TARGETS=("exemplos2")

TIMEOUT=10
INPUTS="$ROOT/tests/inputs"
DATA="$ROOT/tests/data"
# fixed clock: 2026-12-10 14:30:15.00
export COB_CURRENT_DATE="2026/12/10 14:30:15"
export COBOLC_DATE="2026121014301500"
RESULTS="$ROOT/tests/diff_results"

command -v cobc >/dev/null || { echo "GnuCOBOL (cobc) not found: sudo apt install gnucobol"; exit 1; }
command -v java >/dev/null || { echo "java not found (needed by MARS)"; exit 1; }
[ -f "$ROOT/Mars4_5.jar" ] || { echo "Mars4_5.jar not found in $ROOT"; exit 1; }

bison -Wall -d -o parser/parser.tab.c parser/parser.y 2>/dev/null || exit 1
gcc -Wall -Wextra -I. -Iparser lexer/lexer.c parser/parser.tab.c semantic/semantic.c \
    codegen/codegen.c -o cobolc || exit 1

rm -rf "$RESULTS"
mkdir -p "$RESULTS"

normalize() {
    # drop libcob messages, strip trailing blanks and trailing empty lines
    grep -av '^libcob: ' "$1" | sed -e 's/[[:space:]]*$//' | sed -e ':a' -e '/^\n*$/{$d;N;ba' -e '}' > "$1.norm"
    if [ "$LOOSE" -eq 1 ]; then
        sed -E -e 's/(^|[^0-9.])0+([0-9])/\1\2/g' -e 's/\+([0-9])/\1/g' -e 's/ +/ /g' -e 's/^ //' "$1.norm" > "$1.tmp"
        mv "$1.tmp" "$1.norm"
    fi
}

test_one() {
    local file="$1"
    local name base work input status
    base="$(basename "$file")"
    name="${base%.*}"
    work="$(mktemp -d)"
    input=/dev/null
    [ -f "$INPUTS/$name.in" ] && input="$INPUTS/$name.in"

    # reference: GnuCOBOL (fixed format, then free format)
    local incdir
    incdir="$(dirname "$file")"
    if ! cobc -x -I "$incdir" -o "$work/ref" "$file" >"$work/cobc.log" 2>&1 &&
       ! cobc -x -free -I "$incdir" -o "$work/ref" "$file" >"$work/cobc_free.log" 2>&1; then
        echo "SKIP     $file (GnuCOBOL: $(grep -m1 'error' "$work/cobc.log" | sed 's/^[^:]*:[0-9]*: //'))"
        rm -rf "$work"; return
    fi

    # called subprograms -> GnuCOBOL modules
    local todo=("$file") seen=" " cur callee src
    while [ ${#todo[@]} -gt 0 ]; do
        cur="${todo[0]}"; todo=("${todo[@]:1}")
        for callee in $(grep -oiE "CALL[[:space:]]+['\"][A-Za-z0-9_-]+['\"]" "$cur" |
                        sed -E "s/.*['\"]([^'\"]+)['\"]/\1/" | sort -u); do
            case "$seen" in *" $callee "*) continue ;; esac
            seen="$seen$callee "
            src=""
            for ext in cbl cob CBL COB; do
                [ -f "$incdir/$callee.$ext" ] && { src="$incdir/$callee.$ext"; break; }
            done
            [ -z "$src" ] && continue
            cobc -m -I "$incdir" -o "$work/$callee.so" "$src" >>"$work/cobc.log" 2>&1 ||
                cobc -m -free -I "$incdir" -o "$work/$callee.so" "$src" >>"$work/cobc.log" 2>&1
            todo+=("$src")
        done
    done

    if ! ./cobolc "$file" "$work/prog.asm" >"$work/cobolc.log" 2>&1; then
        echo "FAIL     $file (cobolc: $(grep -v '^Warning' "$work/cobolc.log" | head -n 1))"
        rm -rf "$work"; return
    fi

    mkdir -p "$work/ref_run" "$work/mips_run"
    if [ -d "$DATA/$name" ]; then
        cp -r "$DATA/$name/." "$work/ref_run/"
        cp -r "$DATA/$name/." "$work/mips_run/"
    fi
    (cd "$work/ref_run" && COB_LIBRARY_PATH="$work" timeout "$TIMEOUT" ../ref <"$input" >../ref.out 2>&1)
    (cd "$work/mips_run" && timeout "$TIMEOUT" java -Dstdout.encoding=ISO-8859-1 -jar "$ROOT/Mars4_5.jar" nc ../prog.asm \
        <"$input" >../mips.out 2>&1)
    status=$?

    # files left in the working directory (written by the program) must match too
    local f
    for f in $( (cd "$work/ref_run" && find . -type f; cd "$work/mips_run" && find . -type f) | sort -u); do
        if ! cmp -s "$work/ref_run/$f" "$work/mips_run/$f"; then
            for side in ref mips; do
                {
                    echo "=== file ${f#./}"
                    if [ -f "$work/${side}_run/$f" ]; then cat -A "$work/${side}_run/$f"; else echo "(missing)"; fi
                } >>"$work/$side.out"
            done
        fi
    done

    normalize "$work/ref.out"
    normalize "$work/mips.out"

    if [ $status -eq 124 ]; then
        echo "TIMEOUT  $file (MIPS did not finish in ${TIMEOUT}s)"
        diff -u --label "GnuCOBOL" --label "MIPS" "$work/ref.out.norm" "$work/mips.out.norm" \
            >"$RESULTS/$name.diff"
    elif diff -q "$work/ref.out.norm" "$work/mips.out.norm" >/dev/null; then
        echo "OK       $file"
    else
        diff -u --label "GnuCOBOL" --label "MIPS" "$work/ref.out.norm" "$work/mips.out.norm" \
            >"$RESULTS/$name.diff"
        echo "DIFF     $file -> tests/diff_results/$name.diff"
    fi
    rm -rf "$work"
}

export -f test_one normalize
export ROOT LOOSE TIMEOUT INPUTS RESULTS DATA

find "${TARGETS[@]}" -type f \( -iname "*.cbl" -o -iname "*.cob" \) -print0 | sort -z |
    xargs -0 -P "$JOBS" -I{} bash -c 'test_one "$1"' _ {} | sort -k2 | tee "$RESULTS/summary.txt"

echo "----------------------------------------"
for k in OK DIFF TIMEOUT FAIL SKIP; do
    printf "%-8s %s\n" "$k" "$(grep -c "^$k " "$RESULTS/summary.txt")"
done
