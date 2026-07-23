Clear-Host

# ==================================
# MICROSFOT DEFENDER STATUS
# Version: 1.0
# Author: Beatriz Lama
# ==================================

$Defender = Get-MpComputerStatus

Write-Host ""
Write-Host "==========================================" -f Cyan
Write-Host "         MICROSOFT DEFENDER STATUS        " -f Green
Write-Host "==========================================" -f Cyan
Write-Host ""

Write-Host "SECURITY INFORMATION" -f Yellow
Write-Host "--------------------" -f DarkYellow
Write-Host ""

Write-Host "Antivirus                : " -NoNewline -f DarkMagenta

if ($Defender.AntivirusEnabled)
{
    Write-Host "Enabled" -f Green
}
else 
{
    Write-Host "Disabled" -f Red
}

Write-Host ""

Write-Host "Real-Time Protection     : " -NoNewline -f DarkMagenta

if ($Defender.RealTimeProtectionEnabled)
{
    Write-Host "Enabled" -f Green
}
else 
{
    Write-Host "Disabled" -f Red
}

Write-Host ""

Write-Host "Cloud Protection         : " -NoNewline -f DarkMagenta

if ($Defender.IoavProtectionEnabled)
{
    Write-Host "Enabled" -f Green
}
else 
{
    Write-Host "Disabled" -f Red
}

Write-Host ""

Write-Host "Antivirus Engine           : "-NoNewline -f DarkMagenta
Write-Host $Defender.AMEngineVersion -f Cyan

Write-Host "Signature Version          : " -NoNewline -f DarkMagenta
Write-Host $Defender.AntispywareSignatureVersion -f Cyan

Write-Host "Last Signature Update      : " -NoNewline -f DarkMagenta
Write-Host $Defender.AntispywareSignatureLastUpdated -f Cyan

Write-Host "Last Quick Scam            : " -NoNewline -f DarkMagenta
Write-Host $Defender.QuickScanEndTime -f Cyan

Write-Host ""
Read-Host "Press ENTER to exit"