#!/bin/sh
S=/sdcard/MargyCode/fakjob-pages/index.html
fail=0
if grep -q '\.profile-banner { max-width: 480px' "$S"; then echo "FAIL banner cap still present"; fail=1; else echo "PASS banner cap removed"; fi
if grep -q '\.chat-room { max-width: none; width: 100%; border: none; }' "$S"; then echo "PASS desktop layout intact"; else echo "FAIL desktop layout changed"; fail=1; fi
exit $fail
