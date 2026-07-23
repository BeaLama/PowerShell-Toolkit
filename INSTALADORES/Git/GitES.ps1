Clear-Host

# ==================================
# INSTALL GIT
# Version: 1.0
# Author: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "====================================="
Write-Host "         INSTALACIÓN DE GIT          "
Write-Host "====================================="
Write-Host ""

Write-Host "Comprobando Winget..." -NoNewline

if (-not(Get-Command winget -ErrorAction SilentlyContinue))
{
    Write-Host "ERROR" 
    Write-Host ""
    Write-Host "Winget no está instalado en este equipo"
    exit
}

Write-Host "OK"

Write-Host "Comprobando Git..." -NoNewline

if(Get-Command git -ErrorAction SilentlyContinue)
{
    Write-Host "YA INSTALADO"
    Write-Host ""
    Write-Host "Git ya se encuentra instalado."
    git --version
    exit
}

Write-Host "NO INSTALADO"
Write-Host ""
Write-Host "Instalando Git..."
Write-Host ""

winget install --id Git.Git -e --accept-package-argreements --accept-source-argreements

Write-Host ""
Write-Host "Comprobando instalación..." -NoNewline

if (Get-Command git -ErrorAction SilentlyContinue)
{
    Write-Host " CORRECTO" -ForegroundColor Green
    Write-Host ""
    git --version
}
else
{
    Write-Host " ERROR" -ForegroundColor Red
}

Write-Host ""
Read-Host "Pulsa ENTER para finalizar"