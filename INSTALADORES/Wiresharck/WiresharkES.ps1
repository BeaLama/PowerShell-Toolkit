Clear-Host

# ==================================
# INSTALACIÓN DE WIRESHARK
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================="
Write-Host "         INSTALLACIÓN DE WIRESHARK         "
Write-Host "==========================================="
Write-Host ""

Write-Host "Comprobando Winget..." -NoNewline

if (-not (Get-Command winget -ErrorAction SilentlyContinue))
{
    Write-Host " ERROR" -ForegroundColor Red
    Write-Host ""
    Write-Host "Winget no está instalado en este dispositivo." -ForegroundColor Yellow
    exit
}

Write-Host "OK"

Write-Host "Comprobando Wireshark..." -NoNewline

if (Get-Command wireshark -ErrorAction SilentlyContinue)
{
    Write-Host "INSTALADO"
    Write-Host ""
    #wireshark --version
    exit
}

Write-Host "NO INSTALADO"
Write-Host ""
Write-Host "Instalando Wireshark..." -NoNewline
Write-Host ""

winget install --id WiresharkFoundation.Wireshark -e --accept-package-agreements --accept-source-agreements

Write-Host ""
Write-Host "Verificando instalación..." -NoNewline

if (Get-Command wireshar -ErrorAction SilentlyContinue)
{
    Write-Host "CORRECTO"
    #wireshark --version
    exit
}
else 
{
    Write-Host "ERROR"
}

Write-Host ""
Read-Host "Pulsa ENTER para finalizar"