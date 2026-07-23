Clear-Host

# ==================================
# INSTALL GIT
# Version: 1.0
# Author: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "             INSTALL GIT                  " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Winget is available
Write-Host "Checking Winget..." -NoNewline

if (-not (Get-Command winget -ErrorAction SilentlyContinue))
{
    Write-Host " [ERROR]" -ForegroundColor Red
    Write-Host ""
    Write-Host "Winget is not installed on this system." -ForegroundColor Yellow
    Read-Host "Press ENTER to exit"
    exit
}

Write-Host " [OK]" -ForegroundColor Green

# Check if Git is already installed
Write-Host "Checking Git..." -NoNewline

if (Get-Command git -ErrorAction SilentlyContinue)
{
    Write-Host " [INSTALLED]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Git is already installed." -ForegroundColor Green
    Write-Host ""
    git --version
    Read-Host "Press ENTER to exit"
    exit
}

Write-Host " [NOT INSTALLED]" -ForegroundColor Red

Write-Host ""
Write-Host "Installing Git..." -ForegroundColor Cyan
Write-Host ""

winget install --id Git.Git -e `
    --accept-package-agreements `
    --accept-source-agreements

Write-Host ""
Write-Host "Verifying installation..." -NoNewline

if (Get-Command git -ErrorAction SilentlyContinue)
{
    Write-Host " [SUCCESS]" -ForegroundColor Green
    Write-Host ""
    git --version
}
else
{
    Write-Host " [FAILED]" -ForegroundColor Red
}

Write-Host ""
Read-Host "Press ENTER to exit"