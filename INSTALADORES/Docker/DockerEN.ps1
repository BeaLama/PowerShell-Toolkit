Clear-Host

# ==================================
# INSTALL DOCKER DESKTOP
# Version: 1.0
# Author: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "       INSTALL DOCKER DESKTOP             " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Winget is installed
Write-Host "Checking Winget..." -NoNewline

if (-not (Get-Command winget -ErrorAction SilentlyContinue))
{
    Write-Host " ERROR" -ForegroundColor Red
    Write-Host ""
    Write-Host "Winget is not installed on this computer." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press ENTER to exit"
    exit
}

Write-Host " OK" -ForegroundColor Green

# Check if Docker Desktop is already installed
Write-Host "Checking Docker Desktop..." -NoNewline

$DockerInstalled = Test-Path "$env:ProgramFiles\Docker\Docker\Docker Desktop.exe"

if ($DockerInstalled)
{
    Write-Host " ALREADY INSTALLED" -ForegroundColor Yellow
    Write-Host ""

    if (Get-Command docker -ErrorAction SilentlyContinue)
    {
        docker --version
    }

    Write-Host ""
    Read-Host "Press ENTER to exit"
    exit
}

Write-Host " NOT INSTALLED" -ForegroundColor Red

Write-Host ""
Write-Host "Installing Docker Desktop..." -ForegroundColor Cyan
Write-Host ""

winget install --id Docker.DockerDesktop -e --accept-package-agreements --accept-source-agreements

Write-Host ""
Write-Host "Verifying installation..." -NoNewline

if (Test-Path "$env:ProgramFiles\Docker\Docker\Docker Desktop.exe")
{
    Write-Host " SUCCESS" -ForegroundColor Green

    Write-Host ""
    Write-Host "Docker Desktop has been installed successfully." -ForegroundColor Green
    Write-Host "A system restart or logoff may be required before the 'docker' command is available." -ForegroundColor Yellow
}
else
{
    Write-Host " FAILED" -ForegroundColor Red
    Write-Host ""
    Write-Host "Docker Desktop could not be verified." -ForegroundColor Yellow
}

Write-Host ""
Read-Host "Press ENTER to exit"