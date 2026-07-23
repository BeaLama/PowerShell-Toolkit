Clear-Host

# ==================================
# MEMORY MONITOR
# Version: 1.0
# Author: Beatriz Lama
# ==================================

# Memory information
$OS = Get-CimInstance Win32_OperatingSystem

$TotalRAM = [math]::Round($OS.TotalVisibleMemorySize / 1KB,2)
$FreeRAM  = [math]::Round($OS.FreePhysicalMemory / 1KB,2)
$UsedRAM  = [math]::Round($TotalRAM - $FreeRAM,2)
$Usage    = [math]::Round(($UsedRAM / $TotalRAM) * 100,2)

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "             MEMORY MONITOR"
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host ("Total RAM : {0} MB" -f $TotalRAM)
Write-Host ("Used RAM  : {0} MB" -f $UsedRAM)
Write-Host ("Free RAM  : {0} MB" -f $FreeRAM)

Write-Host -NoNewline "Usage     : "

if ($Usage -ge 80)
{
    Write-Host "$Usage %" -ForegroundColor Red
}
elseif ($Usage -ge 60)
{
    Write-Host "$Usage %" -ForegroundColor Yellow
}
else
{
    Write-Host "$Usage %" -ForegroundColor Green
}

Write-Host ""
Write-Host "============= TOP 10 PROCESSES =============" -ForegroundColor Cyan
Write-Host ""

# Encabezados
"{0,-25} {1,-8} {2,-12} {3}" -f "Process","PID","RAM (MB)","Status"

Get-Process |
Sort-Object WorkingSet64 -Descending |
Select-Object -First 10 |
ForEach-Object {

    $RAM = [math]::Round($_.WorkingSet64 / 1MB,2)

    if ($RAM -ge 1000)
    {
        $Color = "Red"
        $Status = "HIGH"
    }
    elseif ($RAM -ge 500)
    {
        $Color = "Yellow"
        $Status = "MEDIUM"
    }
    else
    {
        $Color = "Green"
        $Status = "NORMAL"
    }

    Write-Host ("{0,-25} {1,-8} {2,-12} {3}" -f `
        $_.ProcessName,
        $_.Id,
        $RAM,
        $Status) -ForegroundColor $Color
}