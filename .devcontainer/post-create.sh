#!/usr/bin/env bash
# Runs once, when the codespace or container is created: installs Claude Code, adds a short welcome to every new
# terminal (with the sign-in hint), and runs the setup check. It never fails the build: anything missing shows up as a
# red line in the check.
set -u

npm install -g @anthropic-ai/claude-code >/dev/null 2>&1 \
  || echo "Claude Code didn't install. npm run check-setup says how to fix it."

# The welcome, once per terminal (only in interactive shells; added once, even if this runs again). In a browser
# codespace, the sign-in's automatic route opens a "localhost" tab that can't load, so the welcome names the code route.
welcome='[ -n "$PS1" ] && printf "\n  Harbor & Pine practice: type claude to sign in, then paste the first Try it.\n  Signing in: a tab that opens by itself to localhost and can'"'"'t reach the page is normal here: close it.\n  Then, in this Terminal panel, Ctrl+click the blue https://claude.ai/oauth/authorize line under\n  \"Browser didn'"'"'t open?\", click Open, then Authorize. Copy the code the page shows, click here at\n  \"Paste code here if prompted\", press Ctrl+V and Enter.\n\n"'
grep -qF "Harbor & Pine practice: type claude" ~/.bashrc 2>/dev/null || echo "$welcome" >> ~/.bashrc

npm run check-setup || true
