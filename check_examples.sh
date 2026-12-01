#!/bin/sh
# Builds the interactive examples and compares their output for fixed inputs.
# Usage: sh check_examples.sh   (needs gprbuild)
set -e
cd "$(dirname "$0")"
fail=0
check() {  # name, input, expected substring
  out=$(printf -- "$2" | ./bin/"$1" 2>&1 || true)
  case "$out" in
    *"$3"*) ;;
    *) echo "FAIL $1 (input: $2): expected '$3' in:"; echo "$out"; fail=1 ;;
  esac
}
for p in arithmetic control_structures subprograms use_math_utils; do
  gprbuild -q -P ada_language_guide.gpr $p.adb -cargs -gnat2022 -gnata
done
check arithmetic '7\n2\n' 'Sum:  9'
check arithmetic '7\n2\n' 'Quotient:  3.50000E+00'
check arithmetic '5\n0\n' 'Quotient: undefined (division by zero)'
check control_structures '-3\nb\n' 'Negative'
check control_structures '-3\nb\n' 'You chose B'
check subprograms '12\n' '12 squared =  144'
check use_math_utils '4\n9\n' 'Difference: -5'
if [ $fail -eq 0 ]; then echo "all example checks passed"; else exit 1; fi
