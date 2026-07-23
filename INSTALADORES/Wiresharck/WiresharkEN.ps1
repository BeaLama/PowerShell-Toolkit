Clear-Host

# ==================================
# INSTALL WIRESHARK
# Version: 1.0
# Author: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================="
Write-Host "             INSTALL WIRESHARK             "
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

Write-Host "Checking Wireshark..." -NoNewline

if (Get-Command wireshark -ErrorAction SilentlyContinue)
{
    Write-Host "ALREADY INSTALLED"
    Write-Host ""
    #wireshark --version
    exit
}

Write-Host "NOT INSTALLED"
Write-Host ""
Write-Host "Installing Wireshark..." -NoNewline
Write-Host ""

winget install --id WiresharkFoundation.Wireshark -e --accept-package-agreements --accept-source-agreements

Write-Host ""
Write-Host "Verifying installation..." -NoNewline

if (Get-Command wireshark -ErrorAction SilentlyContinue)
{
    Write-Host "SUCCESS"
    #wireshark --version
    exit
}
else 
{
    Write-Host "FAILED"
}

Write-Host ""
Read-Host "Press ENTER to exit"