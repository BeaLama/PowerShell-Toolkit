Clear-Host

# ==================================
# SYSTEM CLEANUP
# Version: 1.0
# Author: Beatriz Lama
# ==================================

# Free disk space before cleanup

$Disk = Get-Volume -DriveLetter C
$FreeSpaceBefore = $Disk.SizeRemaining

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "            SYSTEM CLEANUP" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

#-------------------------------------------------------

Write-Host "CLEANING TEMPORARY FILES..." -ForegroundColor Yellow

try
{
    Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction Stop

    Write-Host "Temporary files removed successfully." -ForegroundColor Green
}
catch
{
    Write-Host "Unable to remove all temporary files." -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------

Write-Host "CLEANING WINDOWS TEMP..." -ForegroundColor Yellow

try
{
    Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction Stop

    Write-Host "Windows Temp cleaned successfully." -ForegroundColor Green
}
catch
{
    Write-Host "Unable to clean Windows Temp." -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------

Write-Host "EMPTYING RECYCLE BIN..." -ForegroundColor Yellow

try
{
    Clear-RecycleBin -Force -ErrorAction Stop

    Write-Host "Recycle Bin emptied successfully." -ForegroundColor Green
}
catch
{
    Write-Host "Unable to empty the Recycle Bin." -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------

Write-Host "FLUSHING DNS CACHE..." -ForegroundColor Yellow

try
{
    ipconfig /flushdns | Out-Null

    Write-Host "DNS cache cleared successfully." -ForegroundColor Green
}
catch
{
    Write-Host "Unable to clear the DNS cache." -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------

# Free disk space after cleanup

$Disk = Get-Volume -DriveLetter C
$FreeSpaceAfter = $Disk.SizeRemaining

$BeforeGB = [math]::Round($FreeSpaceBefore / 1GB,2)
$AfterGB = [math]::Round($FreeSpaceAfter / 1GB,2)
$Recovered = [math]::Round(($FreeSpaceAfter - $FreeSpaceBefore) / 1GB,2)

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "               SUMMARY" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Free space before : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$BeforeGB GB" -ForegroundColor Cyan

Write-Host "Free space after  : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$AfterGB GB" -ForegroundColor Cyan

Write-Host "Recovered space   : " -NoNewline -ForegroundColor DarkMagenta

if ($Recovered -gt 0)
{
    Write-Host "$Recovered GB" -ForegroundColor Green
}
else
{
    Write-Host "$Recovered GB" -ForegroundColor Yellow
}

Write-Host ""
Read-Host "Press ENTER to exit"