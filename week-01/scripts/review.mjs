#!/usr/bin/env node
// Ask a second agent (Codex, from a different model family) for a readiness verdict.
// It gets only what it needs: the plan and acceptance criteria, and at the merge gate the diff
// and the test results. It runs read-only and changes nothing. A person makes the call.
//
//   node scripts/review.mjs plan  <plan.md>          after the plan, before any code
//   node scripts/review.mjs merge <plan.md> [base]   before a pull request merges

import { spawnSync } from "node:child_process";
import { readFileSync } from "node:fs";

const [gate, planFile, base = "main"] = process.argv.slice(2);
if (!["plan", "merge"].includes(gate) || !planFile) {
  console.error("usage: node scripts/review.mjs plan|merge <plan.md> [base]");
  process.exit(2);
}
const run = (cmd, args) => spawnSync(cmd, args, { encoding: "utf8", maxBuffer: 16 * 1024 * 1024 });
const parts = [`PLAN AND ACCEPTANCE CRITERIA (${planFile}):\n${readFileSync(planFile, "utf8")}`];
if (gate === "merge") {
  const d = run("git", ["diff", `${base}...HEAD`]);
  // No evidence, no verdict: a failed or empty diff stops the review instead of reaching the reviewer
  if (d.status !== 0 || !d.stdout.trim()) { console.error(`git diff ${base}...HEAD failed or is empty; nothing to review`); process.exit(1); }
  parts.push(`DIFF (git diff ${base}...HEAD):\n${d.stdout}`);
  const t = spawnSync("npm", ["test"], { encoding: "utf8", shell: process.platform === "win32", maxBuffer: 16 * 1024 * 1024 });
  parts.push(`TEST RESULTS (npm test, exit code ${t.status}):\n${t.stdout}${t.stderr}`);
}

const ask = gate === "plan"
  ? "Review this plan against its acceptance criteria before any code is written."
  : "Review this change against its plan and acceptance criteria, using the diff and the test results.";
const prompt = `You are the reviewer at a gate. The builder was a different agent. ${ask}
Don't change any files. Be specific and brief. Use exactly this format:

VERDICT: READY | READY WITH FIXES | NOT READY
REASONS:
- (at most five bullets, each naming the file or the criterion)
FIXES:
- (only the changes needed before this can move on; "none" if READY)

${parts.join("\n\n")}`;

// Before asking, check the reviewer can answer, and say how to fix it when it can't.
const codex = process.env.CODEX_BIN || "codex";
const stop = (lines) => { console.error(lines.join("\n")); process.exit(1); };
if (run(codex, ["--version"]).error) stop([
  "No reviewer: Codex isn't installed here.",
  "Fix: npm install -g @openai/codex",
  "No Codex plan? A second Claude Code session in plan mode can play the reviewer (see the repo's README).",
]);
if (run(codex, ["login", "status"]).status !== 0) stop([
  "No reviewer: Codex isn't signed in.",
  "Fix: codex login --device-auth, approve the code in your work browser, then run this again.",
]);
const r = spawnSync(codex, ["exec", "--sandbox", "read-only", "--color", "never", "-"], { input: prompt, encoding: "utf8", maxBuffer: 16 * 1024 * 1024 });
// codex exec echoes the whole prompt before any error, so show only the last lines.
if (r.status !== 0) stop([(r.stderr || "").trim().split("\n").slice(-6).join("\n") || "codex exec failed"]);
process.stdout.write(r.stdout.trim() + "\n");
