# Harbor & Pine practice

**Recommended: in your browser, fully separate, nothing installed.**

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/harbor-pine-supply/harbor-pine-practice)

**Prefer your own computer?** One line installs the standard tools (Git, Node.js, VS Code, Claude Code) like normal apps, only the ones you don't have, and keeps the practice files in a folder of their own.

**Windows:** paste this in PowerShell
```powershell
irm https://raw.githubusercontent.com/harbor-pine-supply/harbor-pine-practice/main/setup.ps1 | iex
```

**Mac:** paste this in Terminal (being tested; Codespaces works on any Mac today)
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/harbor-pine-supply/harbor-pine-practice/main/setup.sh)"
```

Then type `claude`, sign in, and paste the first Try it.

---

## What happens

Your sandbox for the course's Try it pages: one folder per week. Harbor & Pine Supply is a fictional company, and every value here is made up: nothing in this repo touches a real system, and the refund tool pays nothing.

- **Codespaces:** click **Create new codespace**. VS Code opens in your browser with everything installed, and its terminal is already in `week-01`. If VS Code asks whether you trust the authors, click **Trust Folder & Continue** (this is the course's own practice repo).
- **Windows or Mac:** the line installs only what's missing (Git, Node.js, VS Code and Claude Code; on a Mac, Homebrew first if you don't have it), puts this repo in a `Learning` folder of its own, and opens it in VS Code. It's safe to run again. Read it first if you like: [setup.ps1](setup.ps1), [setup.sh](setup.sh). Then, in VS Code: **Terminal > New Terminal**.

## Which accounts
Use a **personal GitHub account** for Codespaces: its free monthly hours come with personal accounts, many companies switch Codespaces off, and it keeps your learning separate from your work. **Claude Code** can be on a personal plan, or your company's if its policy allows practice use.

## Every week
VS Code's terminal opens in `week-01`. For another week, go to its folder (`cd ../week-02`, and so on), then paste the steps from that week's Try it page. Start Claude Code (`claude`) in the week's folder: each week's guards live in its own `.claude/` and load only there.

Broke something? Put the week back as it was (from the repo's top folder):
```bash
git restore week-01
```

## Check your setup (if something seems off)
```bash
npm run check-setup
```
One line per tool: a green tick, or a red cross with a one-line fix and a link. It only asks each tool for its version; it changes nothing.

## What stays in this folder
Claude Code's settings live in each week's `.claude/`, so they apply only there. Nothing in this repo changes your settings for other projects. Signing in to Claude Code is the one thing kept outside the folder: in a codespace, inside the codespace; on your own computer, in Claude Code's usual place.

**Want your own copy on GitHub?** Use **Use this template** at the top of this page, then clone your copy instead.

**Second opinion (optional):** where a lesson uses a reviewer, a second Claude Code session in plan mode can play that part. Codex works too, if you already use it.
