Clear-Host

# ==================================
# COMPROBACIÓN DE PROCESOS
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

$Procesos = Get-Process

$Lista = @(
    "AnyDesk",
    "TeamViewer",
    "RustDesk",
    "UltraViewer",
    "PsExec",
    "Mimikatz",
    "ProcDump",
    "nc",
    "ncat"
)

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "      COMPROBACION DE PROCESOS" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "PROCESOS CONOCIDOS" -ForegroundColor Yellow
Write-Host "------------------" -ForegroundColor DarkYellow
Write-Host ""

foreach ($Nombre in $Lista)
{
    $Proceso = $Procesos | Where-Object { $_.ProcessName -like "$Nombre*" }

    Write-Host "Proceso      : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host $Nombre -ForegroundColor Cyan

    Write-Host "Estado       : " -NoNewline -ForegroundColor DarkMagenta

    if ($Proceso)
    {
        Write-Host "Detectado" -ForegroundColor Yellow

        Write-Host "PID          : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host ($Proceso.Id -join ", ") -ForegroundColor Cyan
    }
    else
    {
        Write-Host "No detectado" -ForegroundColor Green
    }

    Write-Host "----------------------------------------" -ForegroundColor DarkGray
}

Write-Host ""
Read-Host "Pulse ENTER para finalizar"