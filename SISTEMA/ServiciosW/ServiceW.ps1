clear-host

# ==================================
# WINDOWS SERVICES
# Version: 1.0
# Author: Beatriz Lama
# ==================================

$Services = Get-CimInstance Win32_Service | Sort-Object DisplayName

Write-Host ""
Write-Host "===================================================" -ForegroundColor Cyan
Write-Host "                  WINDOWS SERVICES                 " -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "SERVICES INFORMATION" -ForegroundColor Yellow
Write-Host "------------------------"
Write-Host ""

foreach ($Service in $Services)
{
    Write-Host "Service         : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host $Service.DisplayName -ForegroundColor Cyan

    Write-Host "State:          : " -NoNewline -ForegroundColor DarkMagenta
    
    if ($Service.State -eq "Running")
    {
        Write-Host "Running" -ForegroundColor Green
    }
    else {
        Write-Host "Stopped" -f Red 
    }

    Write-Host "Start Mode       : " -NoNewline -f DarkMagenta

    if ($Service.StartMode -eq "Auto")
    {
        Write-Host "Automatic" -f Green
    }
    elseif ($Service.StartMode -eq "Manual") 
    {
        Write-Host "Manual" -f Yellow    <# Action when this condition is true #>
    }
    else
    {
        Write-Host "Disabled" -f Red
    }

    Write-Host "----------------------------------------" -ForegroundColor DarkGray

}
Write-Host ""
Read-Host "Press ENTER to exit"