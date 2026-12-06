// One Line, No Mercy: Roast Your Wi-Fi — u-mfnakmal-one-line-no-mercy-roast-your-wi-fi-ba753ed6
// This program writes the entry line, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the line and nothing else, so its
// character count is the line's character count (154).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "My Wi-Fi has full bars and zero shame: it drops every video call, buffers at the punchline, and only works flawlessly in the one corner where nobody sits.";

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
