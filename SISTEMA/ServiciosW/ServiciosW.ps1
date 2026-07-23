clear-host

# ==================================
# SERVICIOS DE WINDOWS
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

$Servicios = Get-CimInstance Win32_Service | Sort-Object DisplayName

Write-Host ""
Write-Host "===================================================" -ForegroundColor Cyan
Write-Host "               SERVICIOS DE WINDOWS                " -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "INFORMACIÓN DE SERVICIOS" -ForegroundColor Yellow
Write-Host "------------------------"
Write-Host ""

foreach ($Servicio in $Servicios)
{
    Write-Host "Servicio         : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host $Servicio.DisplayName -ForegroundColor Cyan

    Write-Host "Estado:          : " -NoNewline -ForegroundColor DarkMagenta
    
    if ($Servicio.State -eq "Running")
    {
        Write-Host "En ejecución" -ForegroundColor Green
    }
    else {
        Write-Host "Detenido" -f Red 
    }

    Write-Host "Tipo de inicio    : " -NoNewline -f DarkMagenta

    if ($Servicio.StartMode -eq "Auto")
    {
        Write-Host "Automático" -f Green
    }
    elseif ($Servicio.StartMode -eq "Manual") 
    {
        Write-Host "Manual" -f Yellow    <# Action when this condition is true #>
    }
    else
    {
        Write-Host "Deshabilitado" -f Red
    }

    Write-Host "----------------------------------------" -ForegroundColor DarkGray

}
Write-Host ""
Read-Host "Pulse ENTER para finalizar"