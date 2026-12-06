#!/bin/sh
# Tests for One Line, No Mercy: Roast Your Wi-Fi — u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6
set -eu
cd "$(dirname "$0")"
fail=0
check() { name="$1"; shift; if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi; }
LINE=$(cat line.txt)
LEN=$(python3 -c "import sys; print(len(open('line.txt', encoding='utf-8').read()))")
NLINES=$(grep -c '' line.txt || true)
check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "154 chars, <= 180" test "$LEN" -le 180
check "char count is 154" test "$LEN" -eq 154
check "ends with a period" test "${LINE%\.}" != "$LINE"
check "roasts full bars" sh -c 'grep -q "full bars" line.txt'
check "mentions dropped calls" sh -c 'grep -q "drops every video call" line.txt'
check "mentions the one corner" sh -c 'grep -q "one corner" line.txt'
rm -rf /tmp/roast-wifi-out1 /tmp/roast-wifi-out2
MAKEFUN_OUTPUT_DIR=/tmp/roast-wifi-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/roast-wifi-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/roast-wifi-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/roast-wifi-out1/entry.txt /tmp/roast-wifi-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/roast-wifi-out1/entry.txt line.txt
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'
if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
