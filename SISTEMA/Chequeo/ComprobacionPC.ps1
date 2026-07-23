Clear-Host

# ==================================
# COMPROBACIÓN PC
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

# Disco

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

# Antivirus

$Antivirus = Get-MpComputerStatus

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "           COMPROBACION DE PC            " -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "DISCO" -ForegroundColor Yellow
Write-Host "-----"  -ForegroundColor DarkYellow

Write-Host "Unidad             : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$($Disco.DriveLetter):" -ForegroundColor Cyan
Write-Host "Espacio Libre      : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$EspacioLibre GB" -ForegroundColor Cyan

Write-Host "Espacio Total      : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$EspacioTotal GB" -ForegroundColor Cyan

Write-Host "Porcentaje libre   : " -NoNewline -ForegroundColor DarkMagenta

if ($PorcentajeLibre -gt 20)
{
    Write-Host "$PorcentajeLibre %" -ForegroundColor Cyan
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

#-------------------------------------------------------------------------------------

Write-Host "CPU" -ForegroundColor Yellow
Write-Host "-----"  -ForegroundColor DarkYellow

Write-Host "Uso de CPU        : " -NoNewline -ForegroundColor DarkMagenta

if ($UsoCPU -lt 60)
{
    Write-Host "$UsoCPU %" -ForegroundColor Cyan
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

#-------------------------------------------------------------------------------------

Write-Host "INTERNET" -ForegroundColor Yellow
Write-Host "--------"  -ForegroundColor DarkYellow

Write-Host "Internet         : " -NoNewline -ForegroundColor DarkMagenta

if ($Internet)
{
    Write-Host "Connected" -ForegroundColor Green
}
else
{
    Write-Host "Disconnected" -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------------------------------------

Write-Host "MEMORIA RAM" -ForegroundColor Yellow
Write-Host "---"  -ForegroundColor DarkYellow

Write-Host "Uso de RAM        : " -NoNewline -ForegroundColor DarkMagenta

if ($UsoRAM -lt 70)
{
    Write-Host "$UsoRAM %" -ForegroundColor Green
}
elseif ($UsoRAM -lt 90)
{
    Write-Host "$UsoRAM %" -ForegroundColor Cyan
}
else
{
    Write-Host "$UsoRAM %" -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------------------------------------

Write-Host "FIREWALL" -ForegroundColor Yellow
Write-Host "--------"  -ForegroundColor DarkYellow

Write-Host "Firewall         : " -NoNewline -ForegroundColor DarkMagenta

if ($Firewall.Enabled -contains $False)
{
    Write-Host "Disabled" -ForegroundColor Red
}
else
{
    Write-Host "Enabled" -ForegroundColor Green
}
Write-Host ""

#-------------------------------------------------------------------------------------

Write-Host "ANTIVIRUS" -ForegroundColor Yellow
Write-Host "-----"  -ForegroundColor DarkYellow

Write-Host "Antivirus de Microsoft : " -NoNewline -ForegroundColor DarkMagenta

if ($Antivirus.AntivirusEnabled)
{
    Write-Host "Enabled" -ForegroundColor Green
}
else
{
    Write-Host "Disabled" -ForegroundColor Red
}

Write-Host ""

