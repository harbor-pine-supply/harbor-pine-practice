# Harbor & Pine practice

Your sandbox for the course's Try it pages: one folder per week. Harbor & Pine Supply is a fictional company, and every value here is made up: nothing in this repo touches a real system, and the refund tool pays nothing.

You need two things: **VS Code** and **Claude Code**. Everything below happens in VS Code.

## Which accounts
Use a **personal GitHub account** for the course: Codespaces' free hours come with personal accounts, many companies switch Codespaces off, and it keeps your learning separate from your work. **Claude Code** can be on a personal plan, or your company's if its policy allows practice use.

## Start (about 10 minutes, once)

**On your own computer (recommended).** In a terminal, in a folder of its own, away from your other work:
```bash
git clone https://github.com/harbor-pine-supply/harbor-pine-practice.git
cd harbor-pine-practice
code .
```
If you have Docker, VS Code offers **Reopen in Container**: say yes, and Node, git, the GitHub CLI and Claude Code are installed for you, inside the container. Without Docker, carry on in the folder as it is.

**Or in the browser, with nothing to install:** [open it in GitHub Codespaces](https://codespaces.new/harbor-pine-supply/harbor-pine-practice). The same tools are installed for you.

**Want your own copy on GitHub?** Use **Use this template** at the top of this page, then clone your copy instead.

## Check your setup
```bash
npm run check-setup
```
Each line is a green tick, or a red cross with a one-line fix and a link. Fix the red ones and run it again until it ends with `All set.` It only asks each tool for its version or sign-in state; it changes nothing.

## Every week
Each week's Try it starts in that week's folder:
```bash
cd week-01
```
(`week-02`, `week-03` and so on), then paste the steps from the Try it page. When a step uses Claude Code, start it there, in the week's folder (`claude`), or open that folder in VS Code (File → Open Folder): each week's guards live in its own `.claude/` and load only when Claude Code starts in that folder.

Broke something? Put the week back as it was:
```bash
git restore week-01
```

## What stays in this folder
Claude Code's settings live in each week's `.claude/`, so they apply only there. Nothing in this repo changes your settings for other projects. Signing in to Claude Code and to the GitHub CLI is the one thing kept outside the folder: in a container or a codespace, inside that container; on your own computer, in each tool's usual place.

**Second opinion (optional):** where a lesson uses a reviewer, a second Claude Code session in plan mode can play that part. Codex works too, if you already use it.
