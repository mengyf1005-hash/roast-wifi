// One Line, No Mercy: Roast Your Wi-Fi
// make.fun competition u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6
//
// The entry roasts the author's own Wi-Fi network in a single line.
// This program writes that line, and nothing else, where the harness
// looks for it: <output>/entry.txt, or $MAKEFUN_OUTPUT_DIR/entry.txt.
// No trailing newline is written, so the file is exactly 154 characters
// long — inside the competition's gate of 1 to 180 characters.
// The run is deterministic: no network, no clock reads, no randomness.
// Nothing is printed to stdout; the written file is the whole result.
import * as fs from "node:fs";
import * as path from "node:path";

const ROAST =
  "My Wi-Fi has full bars and zero shame: it drops every video call, buffers at the punchline, and only works flawlessly in the one corner where nobody sits.";

const dest = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
fs.mkdirSync(dest, { recursive: true });
fs.writeFileSync(path.join(dest, "entry.txt"), ROAST, "utf8");
