<#
PowerShell helper to initialize a git repo and push to a GitHub remote.
Usage: .\push_to_github.ps1
#>
param(
    [string]$remoteUrl
)

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git is not installed or not in PATH. Install Git from https://git-scm.com/ and try again."
    exit 1
}

if (-not $remoteUrl) {
    $remoteUrl = Read-Host "Enter GitHub repository URL (e.g. https://github.com/username/repo.git)"
}

Write-Host "Initializing repository..."
if (-not (Test-Path ".git")) {
    git init
}

git add .

# only commit if there are changes to commit
$status = git status --porcelain
if (-not [string]::IsNullOrWhiteSpace($status)) {
    git commit -m "Initial commit"
} else {
    Write-Host "No changes to commit."
}

git branch -M main

if (-not (git remote)) {
    git remote add origin $remoteUrl
} else {
    git remote set-url origin $remoteUrl
}

Write-Host "Pushing to remote... (you may be prompted for credentials)"
git push -u origin main

Write-Host "Done."
