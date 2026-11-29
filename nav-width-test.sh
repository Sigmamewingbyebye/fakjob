#!/bin/sh
S=/sdcard/MargyCode/fakjob-pages/index.html
fail=0
if grep -q 'calc(100% - 48px)' "$S"; then echo "FAIL full-width nav still present"; fail=1; else echo "PASS full-width nav removed"; fi
n=$(grep -c 'width: min(560px, 100%);' "$S")
if [ "$n" -ge 2 ]; then echo "PASS nav+hint width restored ($n)"; else echo "FAIL nav width count $n"; fail=1; fi
exit $fail
