Clear-Host

# ==================================
# KNOWN PROCESS CHECK
# Version: 1.0
# Author: Beatriz Lama
# ==================================

$Processes = Get-Process

$ProcessList = @(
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
Write-Host "          KNOWN PROCESS CHECK            " -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "KNOWN PROCESSES" -ForegroundColor Yellow
Write-Host "---------------" -ForegroundColor DarkYellow
Write-Host ""

foreach ($Name in $ProcessList)
{
    $Process = $Processes | Where-Object { $_.ProcessName -like "$Name*" }

    Write-Host "Process      : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host $Name -ForegroundColor Cyan

    Write-Host "Status       : " -NoNewline -ForegroundColor DarkMagenta

    if ($Process)
    {
        Write-Host "Detected" -ForegroundColor Yellow

        Write-Host "PID          : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host ($Process.Id -join ", ") -ForegroundColor Cyan
    }
    else
    {
        Write-Host "Not Detected" -ForegroundColor Green
    }

    Write-Host "----------------------------------------" -ForegroundColor DarkGray
}

Write-Host ""
Read-Host "Press ENTER to exit"