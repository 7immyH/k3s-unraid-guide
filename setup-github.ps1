# setup-github.ps1
# Creates a GitHub repo and pushes the k3s guide as a GitHub Pages site
#
# Prerequisites:
#   - Git installed (https://git-scm.com/downloads)
#   - GitHub CLI installed (https://cli.github.com/)
#   - Run: gh auth login (to authenticate first)
#
# Usage:
#   cd ~\Downloads\k3s-unraid-guide
#   .\setup-github.ps1

$repoName = "k3s-unraid-guide"

Write-Host ""
Write-Host "=== k3s Unraid Guide - GitHub Setup ===" -ForegroundColor Cyan
Write-Host ""

# Check prerequisites
$gitVersion = git --version 2>$null
if (-not $gitVersion) {
    Write-Host "ERROR: Git is not installed. Install from https://git-scm.com/downloads" -ForegroundColor Red
    exit 1
}
Write-Host "[OK] $gitVersion" -ForegroundColor Green

$ghVersion = gh --version 2>$null | Select-Object -First 1
if (-not $ghVersion) {
    Write-Host "ERROR: GitHub CLI is not installed. Install from https://cli.github.com/" -ForegroundColor Red
    Write-Host ""
    Write-Host "After installing, run:  gh auth login" -ForegroundColor Yellow
    exit 1
}
Write-Host "[OK] $ghVersion" -ForegroundColor Green

# Check auth
$authStatus = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Not authenticated. Run:  gh auth login" -ForegroundColor Red
    exit 1
}
Write-Host "[OK] GitHub authenticated" -ForegroundColor Green
Write-Host ""

# Initialize git repo
if (-not (Test-Path ".git")) {
    git init
    Write-Host "[OK] Git repo initialized" -ForegroundColor Green
} else {
    Write-Host "[OK] Git repo already initialized" -ForegroundColor Green
}

# Stage and commit
git add -A
git commit -m "Initial commit: k3s on Unraid setup guide"
Write-Host "[OK] Files committed" -ForegroundColor Green

# Create GitHub repo
Write-Host ""
Write-Host "Creating GitHub repo: $repoName ..." -ForegroundColor Cyan
gh repo create $repoName --public --source=. --push
Write-Host "[OK] Repo created and pushed" -ForegroundColor Green

# Enable GitHub Pages
Write-Host ""
Write-Host "Enabling GitHub Pages..." -ForegroundColor Cyan
gh api `
  --method POST `
  -H "Accept: application/vnd.github+json" `
  "/repos/{owner}/$repoName/pages" `
  -f "source[branch]=main" `
  -f "source[path]=/" 2>$null

if ($LASTEXITCODE -eq 0) {
    Write-Host "[OK] GitHub Pages enabled" -ForegroundColor Green
} else {
    Write-Host "[WARN] Could not auto-enable Pages. Enable manually:" -ForegroundColor Yellow
    Write-Host "       Repo Settings > Pages > Source: Deploy from branch > main > / (root)" -ForegroundColor Yellow
}

# Get the URLs
$repoUrl = gh repo view --json url -q ".url" 2>$null
$username = gh api user -q ".login" 2>$null

Write-Host ""
Write-Host "=== Done! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Repo:  $repoUrl" -ForegroundColor Cyan
Write-Host "Site:  https://$username.github.io/$repoName/" -ForegroundColor Cyan
Write-Host ""
Write-Host "The site takes 1-2 minutes to build. Refresh the URL shortly." -ForegroundColor Yellow
Write-Host ""

# Update README with actual username
if ($username) {
    (Get-Content "README.md") -replace 'YOUR_USERNAME', $username | Set-Content "README.md"
    git add README.md
    git commit -m "Update README with GitHub Pages URL"
    git push
    Write-Host "[OK] README updated with your Pages URL" -ForegroundColor Green
}
