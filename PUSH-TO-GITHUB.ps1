# =============================================================================
# PUSH-TO-GITHUB.ps1
# One-shot script: creates github.com/plutothedev/ai-trading-workflow (public)
# and pushes every file in this folder.
#
# HOW TO RUN
#   1. Open PowerShell
#   2. cd into this folder:
#        cd "C:\Users\pluto\Documents\pluto-mind\03 Projects\content-workflow\process\videos-in-flight\2026-05-nq-claude-tradingview-workflow\outputs\github-repo"
#   3. Run:
#        powershell -ExecutionPolicy Bypass -File .\PUSH-TO-GITHUB.ps1
#
# REQUIREMENTS
#   - git installed and on PATH
#   - gh (GitHub CLI) installed and authenticated (`gh auth login` once)
# =============================================================================

$ErrorActionPreference = "Stop"
$RepoName = "ai-trading-workflow"
$Owner    = "plutothedev"
$Desc     = "The Complete AI Trading Workflow - Claude + TradingView. Free resources for the YouTube masterclass."

Write-Host ""
Write-Host "==========================================" -ForegroundColor Magenta
Write-Host "  Push to GitHub: $Owner/$RepoName" -ForegroundColor Magenta
Write-Host "==========================================" -ForegroundColor Magenta
Write-Host ""

# --- Sanity: are we in the right folder?
if (-not (Test-Path "README.md") -or -not (Test-Path "pinescripts")) {
    Write-Host "ERROR: This script must be run from the github-repo folder." -ForegroundColor Red
    Write-Host "Make sure README.md and the pinescripts/ folder are in the current directory." -ForegroundColor Red
    exit 1
}

# --- Check git
try {
    $gitVersion = git --version
    Write-Host "git OK: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: git not found on PATH. Install from https://git-scm.com/download/win" -ForegroundColor Red
    exit 1
}

# --- Check gh
try {
    $ghVersion = gh --version | Select-Object -First 1
    Write-Host "gh OK:  $ghVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: gh CLI not found. Install from https://cli.github.com/" -ForegroundColor Red
    exit 1
}

# --- Check gh auth
$authStatus = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "gh is not authenticated. Running 'gh auth login' now..." -ForegroundColor Yellow
    gh auth login
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: gh auth failed." -ForegroundColor Red
        exit 1
    }
}
Write-Host "gh auth OK" -ForegroundColor Green
Write-Host ""

# --- git init (idempotent)
if (-not (Test-Path ".git")) {
    Write-Host "Initializing git repo..." -ForegroundColor Cyan
    git init -b main | Out-Null
} else {
    Write-Host "git repo already initialized." -ForegroundColor Cyan
}

# --- git add + commit
Write-Host "Staging files..." -ForegroundColor Cyan
git add .

$status = git status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host "Nothing to commit." -ForegroundColor Yellow
} else {
    Write-Host "Committing..." -ForegroundColor Cyan
    git -c user.email="michaelcinnamon97@gmail.com" -c user.name="pluto" commit -m "Initial release - companion resources for The Complete AI Trading Workflow video"
}

# --- Create remote repo (or use existing)
Write-Host ""
Write-Host "Creating GitHub repo $Owner/$RepoName (public)..." -ForegroundColor Cyan
gh repo view "$Owner/$RepoName" 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "Repo already exists. Wiring as remote and pushing..." -ForegroundColor Yellow
    # Make sure origin is set
    $existingRemote = git remote get-url origin 2>&1
    if ($LASTEXITCODE -ne 0) {
        git remote add origin "https://github.com/$Owner/$RepoName.git"
    }
} else {
    gh repo create "$Owner/$RepoName" --public --description $Desc --source . --remote origin
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: gh repo create failed." -ForegroundColor Red
        exit 1
    }
}

# --- Push
Write-Host ""
Write-Host "Pushing to origin/main..." -ForegroundColor Cyan
git push -u origin main
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: push failed." -ForegroundColor Red
    exit 1
}

# --- Success
Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "  DONE" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Repo:  https://github.com/$Owner/$RepoName" -ForegroundColor White
Write-Host ""
Write-Host "Direct file URLs for YouTube description:" -ForegroundColor White
Write-Host "  https://github.com/$Owner/$RepoName/blob/main/01-course-map.md"
Write-Host "  https://github.com/$Owner/$RepoName/blob/main/02-command-pack.md"
Write-Host "  https://github.com/$Owner/$RepoName/blob/main/03-honest-backtest-audit.md"
Write-Host "  https://github.com/$Owner/$RepoName/blob/main/prompts/10-prompts.md"
Write-Host "  https://github.com/$Owner/$RepoName/blob/main/templates/trading-project-CLAUDE.md"
Write-Host "  https://github.com/$Owner/$RepoName/tree/main/pinescripts"
Write-Host ""
