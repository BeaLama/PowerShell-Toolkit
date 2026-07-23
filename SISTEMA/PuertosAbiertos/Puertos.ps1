Clear-Host

# ==================================
# PUERTOS ABIERTOS
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

$Puertos = Get-NetTCPConnection -State Listen | Sort-Object LocalPort

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "            PUERTOS ABIERTOS              " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "INFORMACION DE PUERTOS" -ForegroundColor Yellow
Write-Host "----------------------" -ForegroundColor DarkYellow
Write-Host ""

foreach ($Puerto in $Puertos)
{
    $Proceso = Get-Process -Id $Puerto.OwningProcess -ErrorAction SilentlyContinue

    Write-Host "Puerto        : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host " $($Puerto.LocalPort)" -ForegroundColor Cyan

    Write-Host ""

    Write-Host "Proceso       : " -NoNewline -ForegroundColor DarkMagenta

    if ($Proceso)
    {
        Write-Host " $($Proceso.ProcessName)" -ForegroundColor Cyan
    }
    else
    {
        Write-Host " Desconocido" -ForegroundColor Red
    }


    Write-Host ""

    Write-Host "PID           : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host " $($Puerto.OwningProcess)" -ForegroundColor Cyan
    Write-Host "---------------------------------------"
    Write-Host ""
} 

Write-Host ""
Read-Host "Pulsa ENTER para finalizar"