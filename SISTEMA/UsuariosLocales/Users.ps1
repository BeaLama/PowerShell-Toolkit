Clear-Host

# ==================================
# LOCAL USERS
# Version: 1.0
# Author: Beatriz Lama
# ==================================

$Users = Get-LocalUser
$Admin = Get-LocalGroupMember -Group "Administradores" -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "             LOCAL USERS             " -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

Write-Host " USER INFORMATIO" -ForegroundColor Yellow
Write-Host "----------------" -ForegroundColor DarkYellow
Write-Host ""

foreach ($User in $Users)
{
    Write-Host "User            : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host $User.Name -ForegroundColor Cyan

    Write-Host "State           : " -NoNewline -ForegroundColor DarkMagenta

    if ($User.Enabled)
    {
        Write-Host "Enabled" -ForegroundColor Green
    }
    else
    {
        Write-Host "Disabled" -ForegroundColor Red
    }

    Write-Host "Administrator   : " -NoNewline -ForegroundColor DarkMagenta

    if ($Admin.Name -contains $User.Name)
    {
        Write-Host "Yes" -ForegroundColor Green
    }
    else
    {
        Write-Host "No" -ForegroundColor Yellow
    }

    Write-Host "Last login      : " -NoNewline -ForegroundColor DarkMagenta

    if ($User.LastLogon)
    {
        Write-Host $User.LastLogon -ForegroundColor Cyan
    }
    else
    {
        Write-Host "Never" -ForegroundColor Yellow
    }

    Write-Host "----------------------------------------" -ForegroundColor DarkGray
}


Write-Host ""
Read-Host "Press ENTER to exit"