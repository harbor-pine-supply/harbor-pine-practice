#!/usr/bin/env bash
# Runs once, when the codespace or container is created: installs Claude Code, adds a short welcome to every new
# terminal (with the sign-in hint), and runs the setup check. It never fails the build: anything missing shows up as a
# red line in the check.
set -u

npm install -g @anthropic-ai/claude-code >/dev/null 2>&1 \
  || echo "Claude Code didn't install. npm run check-setup says how to fix it."

# The welcome, once per terminal (only in interactive shells; added once, even if this runs again). In a browser
# codespace, the sign-in's automatic route opens a "localhost" tab that can't load, so the welcome names the code route.
welcome='[ -n "$PS1" ] && printf "\n  Harbor & Pine practice: type claude to sign in, then paste the first Try it.\n  Signing in: if VS Code offers to open the website, click Cancel. Press c to copy Claude Code'"'"'s link,\n  open it, click Authorize, then copy the code the page shows and paste it here.\n  A localhost tab that won'"'"'t load is normal in a codespace: close it and use that link.\n\n"'
grep -qF "Harbor & Pine practice: type claude" ~/.bashrc 2>/dev/null || echo "$welcome" >> ~/.bashrc

npm run check-setup || true
