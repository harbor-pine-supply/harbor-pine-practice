#!/usr/bin/env bash
# Harbor & Pine practice: set up on a Mac in one line. Paste this in Terminal:
#
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/harbor-pine-supply/harbor-pine-practice/main/setup.sh)"
#
# What it does, in order (safe to run again; each step is skipped when it's already done):
#   1. Installs Homebrew if it's missing (Homebrew's own installer, which asks for your consent and password).
#   2. Installs only what's missing, with brew: git, Node.js, the GitHub CLI, VS Code, Claude Code.
#   3. Clones the practice repo to ~/Learning/harbor-pine-practice (or updates it if it's already there).
#   4. Opens it in VS Code. Then: Terminal > New Terminal, type claude, and sign in.
# It changes nothing else on your computer. If a step fails, it stops and says what to do.
# Options: HP_FOLDER=/somewhere to clone elsewhere; HP_DRYRUN=1 to only print what it would do.
set -euo pipefail

folder="${HP_FOLDER:-$HOME/Learning}"
repo="$folder/harbor-pine-practice"
dry="${HP_DRYRUN:-}"

stop() { printf '\nSetup stopped: %s\n' "$1" >&2; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }
run() { if [ -n "$dry" ]; then printf '           would run: %s\n' "$*"; else "$@"; fi; }

printf 'Harbor & Pine practice setup%s\n\n' "${dry:+ (dry run: nothing is installed or changed)}"
[ "$(uname -s)" = "Darwin" ] || [ -n "$dry" ] || stop "this script is for macOS. On Windows, use setup.ps1; anywhere, use the Codespaces button."

# 1. Homebrew. On Apple silicon it lives in /opt/homebrew, on Intel in /usr/local.
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$("$b" shellenv)"; done
if have brew; then
  echo "  ok       Homebrew"
else
  echo "  install  Homebrew   (its own installer: it asks for your consent and your Mac password)"
  if [ -z "$dry" ]; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" \
      || stop "Homebrew didn't install. See https://brew.sh, then paste the line again."
    for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$("$b" shellenv)"; done
    have brew || stop "Homebrew installed, but this window can't see it yet. Open a new Terminal window and paste the line again."
  fi
fi

# 2. The tools. Node.js counts only if it's version 20 or later.
node_ok=""; have node && [ "$(node --version | sed -E 's/^v([0-9]+).*/\1/')" -ge 20 ] && node_ok=1
tool() { # name, ok, brew arguments...
  local name="$1" ok="$2"; shift 2
  if [ -n "$ok" ]; then echo "  ok       $name"; return; fi
  echo "  install  $name   (brew install $*)"
  run brew install "$@" || stop "brew couldn't install $name. Run: brew doctor, then paste the line again."
}
tool "git"         "$(have git && git --version >/dev/null 2>&1 && echo 1)" git
tool "Node.js"     "$node_ok"                     node
tool "GitHub CLI"  "$(have gh && echo 1)"         gh
tool "VS Code"     "$(have code && echo 1)"       --cask visual-studio-code
tool "Claude Code" "$(have claude && echo 1)"     --cask claude-code

# 3. The practice repo, in a folder of its own.
if [ -d "$repo/.git" ]; then
  echo "  ok       practice repo at $repo (updating it)"
  run git -C "$repo" pull --ff-only --quiet || stop "couldn't update $repo. If you changed files there, run: git -C \"$repo\" status"
elif [ -e "$repo" ]; then
  stop "$repo exists but isn't the practice repo. Move or rename it, then paste the line again."
else
  echo "  clone    practice repo to $repo"
  run mkdir -p "$folder"
  run git clone --quiet https://github.com/harbor-pine-supply/harbor-pine-practice.git "$repo" \
    || stop "git couldn't clone the practice repo. Check your internet connection, then paste the line again."
fi

# 4. Open it. VS Code's terminal starts in week-01.
if [ -n "$dry" ]; then printf '  open     VS Code in %s\n\nDry run done: nothing was changed.\n' "$repo"; exit 0; fi
[ "${HP_NO_OPEN:-}" = "1" ] || code "$repo"
printf '\nAll set. In VS Code: Terminal > New Terminal, type claude, and sign in. Then paste the first Try it.\n'
