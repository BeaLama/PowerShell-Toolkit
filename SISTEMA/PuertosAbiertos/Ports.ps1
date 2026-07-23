Clear-Host

# ==================================
# OPEN PORTS
# Version: 1.0
# Authot: Beatriz Lama
# ==================================

$Ports = Get-NetTCPConnection -State Listen | Sort-Object LocalPort

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "                 OPEN PORTS               " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "PORTS INFORMATION" -ForegroundColor Yellow
Write-Host "-----------------" -ForegroundColor DarkYellow
Write-Host ""

foreach ($Port in $Ports)
{
    $Process = Get-Process -Id $Port.OwningProcess -ErrorAction SilentlyContinue

    Write-Host "Port          : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host " $($Port.LocalPort)" -ForegroundColor Cyan

    Write-Host "Process       : " -NoNewline -ForegroundColor DarkMagenta

    if ($Process)
    {
        Write-Host " $($Process.ProcessName)" -ForegroundColor Cyan
    }
    else
    {
        Write-Host " Unknown" -ForegroundColor Red
    }

    Write-Host "PID           : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host " $($Port.OwningProcess)" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "---------------------------------------"
    Write-Host ""
} 

Write-Host ""
Read-Host "Press ENTER to exit"