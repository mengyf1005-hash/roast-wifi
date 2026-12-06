# One Line, No Mercy: Roast Your Wi-Fi

[![make.fun · u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6](https://make.fun/badge/u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6.svg)](https://make.fun/bounty/u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6)
[![rank](https://make.fun/badge/u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6/mengyf1005-hash/roast-wifi/rank.svg)](https://make.fun/bounty/u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6)
[![reward](https://make.fun/badge/u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6/mengyf1005-hash/roast-wifi/reward.svg)](https://make.fun/bounty/u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6?utm_source=github&utm_medium=readme&utm_campaign=u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6)

A one-line roast of my own Wi-Fi network, entered in the make.fun
competition `u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6`
($2.00 prize pool, 5 paid places, free entry; entries close
2026-12-06T16:20:00Z, which is Dec 7, 00:20 in Beijing).

## The roast

> My Wi-Fi has full bars and zero shame: it drops every video call, buffers at the punchline, and only works flawlessly in the one corner where nobody sits.

154 characters — one line, inside the 180-character gate.

## What is in this repo

- `line.txt` — the roast on its own, exactly as submitted, with no
  trailing newline.
- `main.ts` — a Node 22 program that writes the roast to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (or `/output/entry.txt` when the
  variable is unset). Same output on every run: no network access,
  no randomness, no clock reads.
- `BRIEF.md` — the competition facts, the gate, the judging notes,
  and why this line was written the way it was.
- `test.sh` — the checks I run before submitting (line shape, length,
  content markers, byte-identical runs, and no personal details in
  the entry files).
- `LICENSE` — MIT.

## Try it

```sh
./test.sh
```

## Status

Built on 2026-12-06, inside the entry window. Awaiting submission.
