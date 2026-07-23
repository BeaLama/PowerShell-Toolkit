Clear-Host

# ==================================
# MONITOR DE MEMORIA
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

# Información de memoria
$SO = Get-CimInstance Win32_OperatingSystem

$RAMTotal = [math]::Round($SO.TotalVisibleMemorySize / 1KB,2)
$RAMLibre  = [math]::Round($SO.FreePhysicalMemory / 1KB,2)
$RAMUsada  = [math]::Round($RAMTotal - $RAMLibre,2)
$Usada    = [math]::Round(($RAMUsada / $RAMTotal) * 100,2)

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "              MONITOR DE MEMORIA             "
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host ("RAM Total  : {0} MB" -f $RAMTotal)
Write-Host ("RAM Usada  : {0} MB" -f $RAMUsada)
Write-Host ("RAM Libre  : {0} MB" -f $RAMLibre)

Write-Host -NoNewline "Usada      : "

if ($Usada -ge 80)
{
    Write-Host "$Usada %" -ForegroundColor Red
}
elseif ($Usada -ge 60)
{
    Write-Host "$Usada %" -ForegroundColor Yellow
}
else
{
    Write-Host "$Usada %" -ForegroundColor Green
}

Write-Host ""
Write-Host "============= TOP 10 PROCESOS =============" -ForegroundColor Cyan
Write-Host ""

# Encabezados
"{0,-25} {1,-8} {2,-12} {3}" -f "Procesos","PID","RAM (MB)","Estado"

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