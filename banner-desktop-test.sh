#!/bin/sh
S=/sdcard/MargyCode/fakjob-pages/index.html
fail=0
if grep -q '\.profile-banner { max-width: 480px' "$S"; then echo "PASS banner capped at 480px"; else echo "FAIL banner cap missing"; fail=1; fi
if grep -q '\.profile-banner { max-width: 480px; margin: 0 auto;' "$S"; then echo "PASS banner centered"; else echo "FAIL banner not centered"; fail=1; fi
exit $fail
