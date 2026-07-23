Clear-Host

# ==================================
# INSTALL PYTHON
# Version: 1.0
# Author: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================="
Write-Host "              INSTALL PYTHON               "
Write-Host "==========================================="
Write-Host ""

Write-Host "Checking Winget..." -NoNewline

if (-not (Get-Command winget -ErrorAction SilentlyContinue))
{
    Write-Host " ERROR" -ForegroundColor Red
    Write-Host ""
    Write-Host "Winget is not installed in this computer." -ForegroundColor Yellow
    exit
}

Write-Host "OK"

Write-Host "Checking Python..." -NoNewline

if (Get-Command python -ErrorAction SilentlyContinue)
{
    Write-Host "ALREADY INSTALLED"
    Write-Host ""
    Python3 --version
    exit
}

Write-Host "NOT INSTALLED"
Write-Host ""
Write-Host "Installing Python..." -NoNewline
Write-Host ""

winget install --id Python.Python.3.13 -e --accept-package-agreements --accept-source-agreements

Write-Host ""
Write-Host "Verifying installation..." -NoNewline

if (Get-Command pyhton -ErrorAction SilentlyContinue)
{
    Write-Host "SUCCESS"
    python3 --version
    exit
}
else 
{
    Write-Host "FAILED"
}

Write-Host ""
Read-Host "Press ENTER to exit"