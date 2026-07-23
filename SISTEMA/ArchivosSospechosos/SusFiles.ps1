Clear-Host

#=========================
# SUSPICIOUS FILES
# Version: 1.0
# Author: Beatriz Lama
#=========================

$Paths = @(
    "$env:USERPROFILE\Downloads",
    "$env:USERPROFILE\Desktop",
    "$env:TEMP"
)

$Extensions = @(
    "*.exe",
    "*.msi",
    "*.bat",
    "*.cmd",
    "*.vbs",
    "*.js",
    "*.ps1"
)

Write-Host ""
Write-Host "========================================" -f Cyan
Write-Host "         SUSPICIOUS FILES SERACH         " -f Green
Write-Host "========================================" -f Cyan
Write-Host ""

Write-Host "FILES FOUND" -f Yellow
Write-Host "--------------------" -f DarkYellow

$Found = $false

foreach ($Path in $Paths)
{
    foreach ($Extension in $Extensions)
    {
        $Files = Get-ChildItem -Path $Path -Filter $Extension -File -ErrorAction SilentlyContinue

        foreach ($File in $Files)
        {
            $Found = $true

            Write-Host "Nombre     : " -NoNewline
            Write-Host $File.Name

            Write-Host "Ruta       : " -NoNewline
            Write-Host $File.FullName

            Write-Host "Tamaño     : " -NoNewline
            Write-Host ("{0:N2} MB" -f ($File.Length / 1MB))

            Write-Host "Modificado : " -NoNewline
            Write-Host $File.LastWriteTime

            Write-Host "----------------------------------------"
            Write-Host ""
        }
    }
}

if (-not $Found)
{
    Write-Host "No suspiciuos files were found"
}

Write-Host ""
Read-Host "Press ENTER to exit"