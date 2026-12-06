#!/bin/sh
# Verification for the Roast Your Wi-Fi one-line entry.
# Competition: u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6
set -eu
cd "$(dirname "$0")"

bad=0
pass() { printf 'PASS: %s\n' "$1"; }
fail() { printf 'FAIL: %s\n' "$1"; bad=1; }
want() { # want <name> <command...>
  desc="$1"; shift
  if "$@" >/dev/null 2>&1; then pass "$desc"; else fail "$desc"; fi
}

TEXT=$(cat line.txt)
SIZE=$(python3 -c "import sys; print(len(open('line.txt', encoding='utf-8').read()))")
COUNT=$(grep -c '' line.txt || true)

want "line.txt is present and non-empty" test -s line.txt
want "exactly one line" test "$COUNT" -eq 1
want "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
want "at most 180 characters" test "$SIZE" -le 180
want "exactly 154 characters" test "$SIZE" -eq 154
want "ends with a full stop" test "${TEXT%\.}" != "$TEXT"
want "calls out the full bars" sh -c 'grep -q "full bars" line.txt'
want "calls out the dropped video calls" sh -c 'grep -q "drops every video call" line.txt'
want "calls out the one corner" sh -c 'grep -q "one corner" line.txt'

rm -rf /tmp/roast-wifi-run-a /tmp/roast-wifi-run-b
MAKEFUN_OUTPUT_DIR=/tmp/roast-wifi-run-a node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/roast-wifi-run-b node main.ts
want "first run wrote entry.txt" test -s /tmp/roast-wifi-run-a/entry.txt
want "both runs agree byte for byte" cmp -s /tmp/roast-wifi-run-a/entry.txt /tmp/roast-wifi-run-b/entry.txt
want "entry.txt is line.txt byte for byte" cmp -s /tmp/roast-wifi-run-a/entry.txt line.txt
want "entry.txt has no trailing newline" sh -c 'test "$(tail -c 1 /tmp/roast-wifi-run-a/entry.txt | wc -l | tr -d " ")" -eq 0'
want "no email addresses in the entry files" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
want "no home directory paths in the entry files" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
want "no phone-like digit strings in the entry files" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'

if [ "$bad" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
