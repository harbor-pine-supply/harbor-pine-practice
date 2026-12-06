# Harbor & Pine practice: set up on Windows in one line. Paste this in PowerShell:
#
#   irm https://raw.githubusercontent.com/harbor-pine-supply/harbor-pine-practice/main/setup.ps1 | iex
#
# What it does, in order (safe to run again; each step is skipped when it's already done):
#   1. Installs only what's missing, with winget: Git, Node.js LTS, VS Code, Claude Code.
#   2. Clones the practice repo to C:\Learning\harbor-pine-practice (or updates it if it's already there).
#   3. Opens it in VS Code. Then: Terminal > New Terminal, type claude, and sign in.
# It changes nothing else on your computer. If a step fails, it stops and says what to do.
# Options: $env:HP_FOLDER = "D:\Somewhere" to clone elsewhere; $env:HP_DRYRUN = "1" to only print what it would do.

& {  # its own scope: nothing is left behind in your PowerShell session
  $ErrorActionPreference = 'Stop'
  $folder = if ($env:HP_FOLDER) { $env:HP_FOLDER } else { 'C:\Learning' }
  $repo   = Join-Path $folder 'harbor-pine-practice'
  $dry    = $env:HP_DRYRUN -eq '1'

  function Have($cmd) { [bool](Get-Command $cmd -ErrorAction SilentlyContinue) }
  function Refresh-Path { $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User') }
  function Stop-Setup($msg) { Write-Host "`nSetup stopped: $msg" -ForegroundColor Red; throw $msg }

  Write-Host "Harbor & Pine practice setup$(if ($dry) { ' (dry run: nothing is installed or changed)' })`n"

  # 1. The tools. Node.js counts only if it's version 20 or later.
  $nodeOk = (Have node) -and ([int]((node --version) -replace '^v(\d+).*', '$1') -ge 20)
  $tools = @(
    @{ Name = 'Git';         Ok = (Have git);    Id = 'Git.Git';                    Cmd = 'git' },
    @{ Name = 'Node.js LTS'; Ok = $nodeOk;       Id = 'OpenJS.NodeJS.LTS';          Cmd = 'node' },
    @{ Name = 'VS Code';     Ok = (Have code);   Id = 'Microsoft.VisualStudioCode'; Cmd = 'code' },
    @{ Name = 'Claude Code'; Ok = (Have claude); Id = 'Anthropic.ClaudeCode';       Cmd = 'claude' }
  )
  $missing = @($tools | Where-Object { -not $_.Ok })
  foreach ($tool in $tools | Where-Object { $_.Ok }) { Write-Host "  ok       $($tool.Name)" -ForegroundColor Green }
  if ($missing.Count -and -not (Have winget)) { Stop-Setup "winget isn't available. Install 'App Installer' from the Microsoft Store, then paste the line again." }
  foreach ($t in $missing) {
    Write-Host "  install  $($t.Name)   (winget install --id $($t.Id))" -ForegroundColor Yellow
    if ($dry) { continue }
    winget install --id $t.Id --exact --source winget --silent --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -ne 0) { Stop-Setup "winget couldn't install $($t.Name) (exit code $LASTEXITCODE). Install it from its website, then paste the line again." }
    Refresh-Path
    if (-not (Have $t.Cmd)) { Stop-Setup "$($t.Name) is installed, but this window can't see it yet. Close PowerShell, open a new one, and paste the line again." }
  }

  # 2. The practice repo, in a folder of its own.
  if (Test-Path (Join-Path $repo '.git')) {
    Write-Host "  ok       practice repo at $repo (updating it)" -ForegroundColor Green
    if (-not $dry) { git -C $repo pull --ff-only --quiet; if ($LASTEXITCODE -ne 0) { Stop-Setup "couldn't update $repo. If you changed files there, run: git -C `"$repo`" status" } }
  } elseif (Test-Path $repo) {
    Stop-Setup "$repo exists but isn't the practice repo. Move or rename it, then paste the line again."
  } else {
    Write-Host "  clone    practice repo to $repo" -ForegroundColor Yellow
    if (-not $dry) {
      New-Item -ItemType Directory -Force -Path $folder | Out-Null
      git clone --quiet https://github.com/harbor-pine-supply/harbor-pine-practice.git $repo
      if ($LASTEXITCODE -ne 0) { Stop-Setup "git couldn't clone the practice repo. Check your internet connection, then paste the line again." }
    }
  }

  # 3. Open it. VS Code's terminal starts in week-01.
  if ($dry) { Write-Host "  open     VS Code in $repo"; Write-Host "`nDry run done: nothing was changed."; return }
  if ($env:HP_NO_OPEN -ne '1') { code $repo }
  Write-Host "`nAll set. In VS Code: Terminal > New Terminal, type claude, and sign in. Then paste the first Try it." -ForegroundColor Green
}
