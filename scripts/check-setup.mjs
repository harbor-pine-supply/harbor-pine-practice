#!/usr/bin/env node
// Is this machine ready for the course's Try it pages? One line per tool: a green tick, or a red cross with a one-line
// fix and a link. Read-only: it only asks each tool for its version or sign-in state, and writes nothing.
// It never crashes: a tool that's missing, or that fails to answer, is a red line, not an error.
//   npm run check-setup        exit 0 when everything required is ready, 1 when something needs fixing
import { spawnSync } from "node:child_process";

const color = process.stdout.isTTY && !process.env.NO_COLOR;
const green = (s) => (color ? `\x1b[32m${s}\x1b[0m` : s), red = (s) => (color ? `\x1b[31m${s}\x1b[0m` : s), dim = (s) => (color ? `\x1b[2m${s}\x1b[0m` : s);

/** Run a command; never throw. { ok, out } */
function ask(cmd, args) {
  try {
    const r = spawnSync(cmd, args, { encoding: "utf8", shell: process.platform === "win32", timeout: 20000 });
    if (r.error) return { ok: false, out: r.error.code === "ENOENT" ? "not found" : String(r.error.message) };
    const out = `${r.stdout ?? ""}${r.stderr ?? ""}`.trim();
    // Through a Windows shell a missing tool is an exit code and a message, not ENOENT; say it the same way.
    if (r.status !== 0 && /is not recognized as an internal or external command|command not found|No such file or directory/i.test(out)) return { ok: false, out: "not found" };
    return { ok: r.status === 0, out };
  } catch (e) {
    return { ok: false, out: String(e?.message ?? e) };
  }
}
const firstLine = (s) => String(s).split(/\r?\n/).find((l) => l.trim()) ?? "";

const checks = [
  {
    name: "Node.js 20 or later",
    run: () => {
      const major = Number(process.versions.node.split(".")[0]);
      return { ok: major >= 20, detail: `Node ${process.versions.node}` };
    },
    fix: "Install Node.js 22 LTS.",
    link: "https://nodejs.org/en/download",
  },
  {
    name: "git",
    run: () => { const r = ask("git", ["--version"]); return { ok: r.ok, detail: r.ok ? firstLine(r.out) : r.out }; },
    fix: "Install git, then open a new terminal.",
    link: "https://git-scm.com/downloads",
  },
  {
    name: "GitHub CLI (gh)",
    run: () => { const r = ask("gh", ["--version"]); return { ok: r.ok, detail: r.ok ? firstLine(r.out) : r.out }; },
    fix: "Install the GitHub CLI, then open a new terminal.",
    link: "https://cli.github.com/",
  },
  {
    name: "GitHub CLI signed in",
    needs: "GitHub CLI (gh)",
    run: () => { const r = ask("gh", ["auth", "status"]); return { ok: r.ok, detail: r.ok ? "signed in" : "not signed in" }; },
    fix: "Run: gh auth login   (choose GitHub.com, then sign in with the browser)",
    link: "https://cli.github.com/manual/gh_auth_login",
  },
  {
    name: "Claude Code",
    run: () => { const r = ask("claude", ["--version"]); return { ok: r.ok, detail: r.ok ? firstLine(r.out) : r.out }; },
    fix: "Install Claude Code, then run: claude   (it asks you to sign in the first time)",
    link: "https://docs.claude.com/en/docs/claude-code/setup",
  },
];

console.log("Checking your setup for the Harbor & Pine practice repo\n");
const results = new Map();
let failed = 0;
for (const c of checks) {
  if (c.needs && !results.get(c.needs)) { console.log(`${red("✖")} ${c.name} ${dim("(skipped: needs " + c.needs + ")")}`); failed++; results.set(c.name, false); continue; }
  let r;
  try { r = c.run(); } catch (e) { r = { ok: false, detail: String(e?.message ?? e) }; }
  results.set(c.name, r.ok);
  if (r.ok) console.log(`${green("✔")} ${c.name} ${dim(r.detail ?? "")}`);
  else { failed++; console.log(`${red("✖")} ${c.name} ${dim(r.detail ?? "")}\n    Fix: ${c.fix}\n    How: ${c.link}`); }
}
console.log(failed ? `\n${red(failed + " to fix")}, then run npm run check-setup again.` : `\n${green("All set.")} Next: cd week-01, then paste the first Try it.`);
process.exitCode = failed ? 1 : 0;
