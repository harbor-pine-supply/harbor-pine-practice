# Harbor & Pine practice

**Start here: in your browser, fully separate, nothing installed.**

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/harbor-pine-supply/harbor-pine-practice)

Click **Create new codespace**. VS Code opens in your browser with everything installed, and its terminal is already in `week-01`. If VS Code asks whether you trust the authors, click **Trust Folder & Continue** (this is the course's own practice repo). Then type `claude`, sign in, and paste the first Try it.

**Signing in to Claude Code in a codespace:**
1. A tab may open by itself and go to `localhost:…/callback`, saying it can't reach this page. That's normal in a codespace, not a firewall: close it.
2. In the **Terminal** panel, under "Browser didn't open? Use the URL below", **Ctrl+click** the blue `https://claude.ai/oauth/authorize…` line, then click **Open**.
3. Click **Authorize**. The "Authentication code" page shows a code with a **Copy** button: click it.
4. Click into the terminal at "Paste code here if prompted", press **Ctrl+V**, then **Enter**. It says "Login successful. Press Enter to continue".

Use a **personal GitHub account**: Codespaces' free monthly hours cover the course.

---

## About this repo

Your sandbox for the course's Try it pages: one folder per week. Harbor & Pine Supply is a fictional company, and every value here is made up: nothing in this repo touches a real system, and the refund tool pays nothing. It runs only in a codespace, so nothing is installed on your computer and your own setup is never touched.

## Every week
The terminal opens in `week-01`. For another week, go to its folder (`cd ../week-02`, and so on), then paste the steps from that week's Try it page. Start Claude Code (`claude`) in the week's folder: each week's guards live in its own `.claude/` and load only there.

Broke something? Put the week back as it was (from the repo's top folder):
```bash
git restore week-01
```

## Check your setup (if something seems off)
```bash
npm run check-setup
```
Run it from the repo's top folder. One line per tool: a green tick, or a red cross with a one-line fix and a link. Then two lines name who you appear as: the email your commits carry (and the settings file it comes from), and, if you've signed in to the GitHub CLI, its account. It only reads; it changes nothing.

## Questions
- **My company blocks Codespaces.** Use your personal GitHub account.
- **Where does my Claude sign-in live?** Inside the codespace. Nothing in this repo changes your settings anywhere else.
- **Done for the day?** Stop the codespace from [github.com/codespaces](https://github.com/codespaces); delete it when you've finished the course.
- **Want your own copy on GitHub?** Use **Use this template** at the top of this page, then open a codespace on your copy.
- **Second opinion (optional):** where a lesson uses a reviewer, a second Claude Code session in plan mode can play that part.
