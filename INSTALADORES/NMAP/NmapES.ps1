Clear-Host

# ==================================
# INSTALACIÓN NMAP
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================="
Write-Host "            INSTALACIÓN DE NMAP            "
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

Write-Host "Comprobando NMAP..."

if (Get-Command nmap -ErrorAction SilentlyContinue)
{
    Write-Host "YA INSTALADO"
    Write-Host ""
    Write-Host "NMAP ya se encuentra instalado"
    nmap --version
    exit
}

Write-Host "NO INSTALADO"
Write-Host ""
Write-Host "Instalando NMAP..."
Write-Host ""

winget install --id Insecure.Nmap -e --accept-package-agreements --accept-source-agreements

Write-Host ""
Write-Host "Comprobando instalación..."
if (Get-Command nmap -ErrorAction SilentlyContinue)
{
    Write-Host "CORRECTO"
    Write-Host ""
    nmap --version
}
else 
{
    Write-Host "ERROR"
}

Write-Host ""
Read-Host "Pulse ENTER para finalizar"