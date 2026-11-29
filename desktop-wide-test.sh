#!/bin/sh
S=/sdcard/MargyCode/fakjob-pages/index.html
fail=0
check() { if grep -q "$1" "$S"; then echo "PASS $1"; else echo "FAIL $1"; fail=1; fi; }
check 'max-width: none;'
check 'padding-left: 32px'
check '#history-list { display: grid; grid-template-columns: repeat(3, 1fr)'
check 'repeat(6, 1fr)'
check 'width: calc(100% - 48px)'
check '.chat-messages { width: min(1100px, 100%)'
exit $fail
