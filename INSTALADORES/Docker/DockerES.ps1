Clear-Host

# ==================================
# INSTALAR DOCKER DESKTOP
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "       INSTALAR DOCKER DESKTOP            " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Comprobar si Winget está instalado
Write-Host "Comprobando Winget..." -NoNewline

if (-not (Get-Command winget -ErrorAction SilentlyContinue))
{
    Write-Host " ERROR" -ForegroundColor Red
    Write-Host ""
    Write-Host "Winget no está instalado en este equipo." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Pulsa ENTER para finalizar"
    exit
}

Write-Host " OK" -ForegroundColor Green

# Comprobar si Docker Desktop ya está instalado
Write-Host "Comprobando Docker Desktop..." -NoNewline

$DockerInstalado = Test-Path "$env:ProgramFiles\Docker\Docker\Docker Desktop.exe"

if ($DockerInstalado)
{
    Write-Host " YA INSTALADO" -ForegroundColor Yellow
    Write-Host ""

    if (Get-Command docker -ErrorAction SilentlyContinue)
    {
        docker --version
    }

    Write-Host ""
    Read-Host "Pulsa ENTER para finalizar"
    exit
}

Write-Host " NO INSTALADO" -ForegroundColor Red

Write-Host ""
Write-Host "Instalando Docker Desktop..." -ForegroundColor Cyan
Write-Host ""

winget install --id Docker.DockerDesktop -e --accept-package-agreements --accept-source-agreements

Write-Host ""
Write-Host "Comprobando instalación..." -NoNewline

if (Test-Path "$env:ProgramFiles\Docker\Docker\Docker Desktop.exe")
{
    Write-Host " CORRECTO" -ForegroundColor Green

    Write-Host ""
    Write-Host "Docker Desktop se ha instalado correctamente." -ForegroundColor Green
    Write-Host "Es posible que debas reiniciar la sesión o el equipo para que el comando 'docker' esté disponible." -ForegroundColor Yellow
}
else
{
    Write-Host " ERROR" -ForegroundColor Red
    Write-Host ""
    Write-Host "No se ha podido verificar la instalación de Docker Desktop." -ForegroundColor Yellow
}

Write-Host ""
Read-Host "Pulsa ENTER para finalizar"