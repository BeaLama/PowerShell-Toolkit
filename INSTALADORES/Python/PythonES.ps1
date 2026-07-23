Clear-Host

# ==================================
# INSTALACIÓN PYTHON
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================="
Write-Host "           INSTALACIÓN DE PYTHON           "
Write-Host "==========================================="
Write-Host ""

Write-Host "Comprobando Winget..." -NoNewline

if (-not (Get-Command winget -ErrorAction SilentlyContinue))
{
    Write-Host " ERROR" -ForegroundColor Red
    Write-Host ""
    Write-Host "Winget no está instalado en este equipo." -ForegroundColor Yellow
    exit
}

Write-Host "OK"

Write-Host "Comprobando Python..." -NoNewline

$Python = Test-Path "$env:LocalAppData\Programs\Python"

if ($Python)
{
    Write-Host "YA INSTALADO"
    Write-Host ""
    Python3 --version
    exit
}

Write-Host "NO INSTALADO"
Write-Host ""
Write-Host "Instalando Python..." -NoNewline
Write-Host ""

winget install --id Python.Python.3.13 -e --accept-package-agreements --accept-source-agreements

Write-Host ""
Write-Host "Comprobando instalación..." -NoNewline

if (Get-Command pyhton -ErrorAction SilentlyContinue)
{
    Write-Host "CORRECTO"
    python3 --version
    exit
}
else 
{
    Write-Host "ERROR"
}

Write-Host ""
Read-Host "Pulsa ENTER para finalizar"