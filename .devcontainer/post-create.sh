#!/usr/bin/env bash
# Runs once, when the codespace or container is created: installs Claude Code, adds a one-line welcome to every new
# terminal, and runs the setup check. It never fails the build: anything missing shows up as a red line in the check.
set -u

npm install -g @anthropic-ai/claude-code >/dev/null 2>&1 \
  || echo "Claude Code didn't install. npm run check-setup says how to fix it."

# The welcome, once per terminal (only in interactive shells; added once, even if this runs again).
welcome='[ -n "$PS1" ] && printf "\n  Harbor & Pine practice: type claude to sign in, then paste the first Try it.\n\n"'
grep -qF "Harbor & Pine practice: type claude" ~/.bashrc 2>/dev/null || echo "$welcome" >> ~/.bashrc

npm run check-setup || true
