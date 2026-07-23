Clear-Host

# ==================================
# INSTALL NMAP
# Version: 1.0
# Author: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================="
Write-Host "                INSTALL NMAP               "
Write-Host "==========================================="
Write-Host ""

Write-Host "Checking Winget..." -NoNewline

if (-not (Get-Command winget -ErrorAction SilentlyContinue))
{
    Write-Host " ERROR" -ForegroundColor Red
    Write-Host ""
    Write-Host "Winget is not installed on this computer." -ForegroundColor Yellow
    exit
}

Write-Host "OK"

Write-Host "Checking NMAP..."

if (Get-Command nmap -ErrorAction SilentlyContinue)
{
    Write-Host "ALREADY INSTALL"
    Write-Host ""
    Write-Host "NMAP is already installed"
    nmap --version
    exit
}

Write-Host "NOT INSTALLED"
Write-Host ""
Write-Host "Installing NMAP..."
Write-Host ""

winget install --id Insecure.Nmap -e --accept-package-agreements --accept-source-agreements

Write-Host ""
Write-Host "Verifying instalation..."
if (Get-Command nmap -ErrorAction SilentlyContinue)
{
    Write-Host "SUCCESS"
    Write-Host ""
    nmap --version
}
else 
{
    Write-Host "FAILED"
}

Write-Host ""
Read-Host "Press ENTER to exit"