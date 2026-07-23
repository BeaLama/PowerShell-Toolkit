Clear-Host

# ==================================
# PC HEALTH CHECK
# Version: 1.0
# Author: Beatriz Lama
# ==================================

# Disk

$Disco = Get-Volume -DriveLetter C

$EspacioLibre = [math]::Round($Disco.SizeRemaining / 1GB, 2)
$EspacioTotal = [math]::Round($Disco.Size / 1GB, 2)
$PorcentajeLibre = [math]::Round(($Disco.SizeRemaining / $Disco.Size) * 100, 0)

# CPU

$UsoCPU = [math]::Round((Get-Counter '\Procesador(_Total)\% de tiempo de procesador').CounterSamples.CookedValue,2)

# RAM

$Memoria = Get-CimInstance Win32_OperatingSystem

$RAMTotal = [math]::Round($Memoria.TotalVisibleMemorySize / 1MB,2)
$RAMLibre = [math]::Round($Memoria.FreePhysicalMemory / 1MB,2)

$RAMUsada = [math]::Round($RAMTotal - $RAMLibre,2)

$UsoRAM = [math]::Round(($RAMUsada / $RAMTotal) * 100,0)

# Internet

$Internet = Test-Connection google.com -Count 1 -Quiet

# Firewall

$Firewall = Get-NetFirewallProfile

# Microsoft Defender

$Antivirus = Get-MpComputerStatus

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "            PC HEALTH CHECK" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "DISK" -ForegroundColor Yellow
Write-Host "----" -ForegroundColor DarkYellow

Write-Host "Drive              : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$($Disco.DriveLetter):" -ForegroundColor Cyan

Write-Host "Free Space         : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$EspacioLibre GB" -ForegroundColor Cyan

Write-Host "Total Space        : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$EspacioTotal GB" -ForegroundColor Cyan

Write-Host "Free Space (%)     : " -NoNewline -ForegroundColor DarkMagenta

if ($PorcentajeLibre -gt 20)
{
    Write-Host "$PorcentajeLibre %" -ForegroundColor Green
}
elseif ($PorcentajeLibre -gt 10)
{
    Write-Host "$PorcentajeLibre %" -ForegroundColor Yellow
}
else
{
    Write-Host "$PorcentajeLibre %" -ForegroundColor Red
}

Write-Host ""

#---------------------------------------------------------------

Write-Host "CPU" -ForegroundColor Yellow
Write-Host "---" -ForegroundColor DarkYellow

Write-Host "CPU Usage          : " -NoNewline -ForegroundColor DarkMagenta

if ($UsoCPU -lt 60)
{
    Write-Host "$UsoCPU %" -ForegroundColor Green
}
elseif ($UsoCPU -lt 85)
{
    Write-Host "$UsoCPU %" -ForegroundColor Yellow
}
else
{
    Write-Host "$UsoCPU %" -ForegroundColor Red
}

Write-Host ""

#---------------------------------------------------------------

Write-Host "INTERNET" -ForegroundColor Yellow
Write-Host "--------" -ForegroundColor DarkYellow

Write-Host "Connection         : " -NoNewline -ForegroundColor DarkMagenta

if ($Internet)
{
    Write-Host "Connected" -ForegroundColor Green
}
else
{
    Write-Host "Disconnected" -ForegroundColor Red
}

Write-Host ""

#---------------------------------------------------------------

Write-Host "MEMORY" -ForegroundColor Yellow
Write-Host "------" -ForegroundColor DarkYellow

Write-Host "RAM Usage          : " -NoNewline -ForegroundColor DarkMagenta

if ($UsoRAM -lt 70)
{
    Write-Host "$UsoRAM %" -ForegroundColor Green
}
elseif ($UsoRAM -lt 90)
{
    Write-Host "$UsoRAM %" -ForegroundColor Yellow
}
else
{
    Write-Host "$UsoRAM %" -ForegroundColor Red
}

Write-Host ""

#---------------------------------------------------------------

Write-Host "FIREWALL" -ForegroundColor Yellow
Write-Host "--------" -ForegroundColor DarkYellow

Write-Host "Status             : " -NoNewline -ForegroundColor DarkMagenta

if ($Firewall.Enabled -contains $False)
{
    Write-Host "Disabled" -ForegroundColor Red
}
else
{
    Write-Host "Enabled" -ForegroundColor Green
}

Write-Host ""

#---------------------------------------------------------------

Write-Host "MICROSOFT DEFENDER" -ForegroundColor Yellow
Write-Host "-------------------" -ForegroundColor DarkYellow

Write-Host "Antivirus          : " -NoNewline -ForegroundColor DarkMagenta

if ($Antivirus.AntivirusEnabled)
{
    Write-Host "Enabled" -ForegroundColor Green
}
else
{
    Write-Host "Disabled" -ForegroundColor Red
}

Write-Host ""