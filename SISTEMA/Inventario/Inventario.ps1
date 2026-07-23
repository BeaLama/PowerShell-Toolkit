Clear-Host

#==========================================
# INVENTARIO DEL EQUIPO
# Versión: 1.0
# Autora: Beatriz Lama
#==========================================

# Nombre del equipo
$Equipo = $env:COMPUTERNAME

# Usuario
$Usuario = $env:USERNAME

# Fabricante y modelo
$Sistema = Get-CimInstance Win32_ComputerSystem
$Fabricante = $Sistema.Manufacturer
$Modelo = $Sistema.Model

# Número de serie
$BIOS = Get-CimInstance Win32_BIOS
$Serie = $BIOS.SerialNumber

# Sistema operativo

$OS = Get-CimInstance Win32_OperatingSystem
$SistemaOperativo = $OS.Caption
$VersionSO = $OS.Version

# CPU

$CPU = Get-CimInstance Win32_Processor
$CPUNombre = $CPU.Name

# Memoria

$Memoria = Get-CimInstance Win32_ComputerSystem
$RAM = [math]::Round($Memoria.TotalPhysicalMemory / 1GB, 2)

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "        INVENTARIO DEL EQUIPO" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "INFORMACION GENERAL" -ForegroundColor Yellow
Write-Host "-------------------" -ForegroundColor DarkYellow

Write-Host "Nombre del equipo : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Equipo -ForegroundColor Cyan
Write-Host "Usuario           : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Usuario -ForegroundColor Cyan
Write-Host "Fabricante        : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Fabricante -ForegroundColor Cyan
Write-Host "Modelo            : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Modelo -ForegroundColor Cyan
Write-Host "Numero de serie   : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Serie -ForegroundColor Cyan

Write-Host ""

Write-Host "SISTEMA OPERATIVO" -ForegroundColor Yellow
Write-Host "-----------------" -ForegroundColor DarkYellow

Write-Host "Sistema operativo : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $SistemaOperativo -ForegroundColor Cyan
Write-Host "Version           : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $VersionSO -ForegroundColor Cyan

Write-Host ""

Write-Host "HARDWARE" -ForegroundColor Yellow
Write-Host "--------" -ForegroundColor DarkYellow

Write-Host "Procesador        : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $CPUNombre -ForegroundColor Cyan
Write-Host "Memoria           : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$RAM GB" -ForegroundColor Cyan

Write-Host ""