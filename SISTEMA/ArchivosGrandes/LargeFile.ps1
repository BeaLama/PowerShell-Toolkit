Clear-Host

# ==================================
# LARGE FILE FINDER
# Version: 1.1
# Author: Beatriz Lama
# ==================================

# Minimum file size (500 MB)

$MinimumSize = 500MB

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "          LARGE FILE FINDER" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Searching for files larger than 500 MB..." -ForegroundColor Yellow
Write-Host "Please wait..." -ForegroundColor DarkYellow
Write-Host ""

$Files = Get-ChildItem $env:USERPROFILE -File -Recurse -ErrorAction SilentlyContinue |
Where-Object { $_.Length -ge $MinimumSize } |
Sort-Object Length -Descending

if ($Files.Count -eq 0)
{
    Write-Host "No files larger than 500 MB were found." -ForegroundColor Green
}
else
{
    Write-Host "Files found: $($Files.Count)" -ForegroundColor Green
    Write-Host ""

    foreach ($File in $Files)
    {
        $SizeGB = [math]::Round($File.Length / 1GB,2)

        Write-Host "File Name : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host $File.Name -ForegroundColor Cyan

        Write-Host "Path      : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host $File.FullName -ForegroundColor Cyan

        Write-Host "Size      : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host "$SizeGB GB" -ForegroundColor Cyan

        Write-Host "Modified  : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host $File.LastWriteTime -ForegroundColor Cyan

        Write-Host "----------------------------------------" -ForegroundColor DarkGray
    }
}

Write-Host ""
Read-Host "Press ENTER to exit"