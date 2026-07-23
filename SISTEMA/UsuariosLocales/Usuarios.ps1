Clear-Host

# ==================================
# USUARIOS LOCALES
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

$Usuarios = Get-LocalUser
$Administradores = Get-LocalGroupMember -Group "Administradores" -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "          USUARIOS LOCALES           " -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

Write-Host " INFORMACION DE USUARIOS" -ForegroundColor Yellow
Write-Host "------------------------" -ForegroundColor DarkYellow
Write-Host ""

foreach ($Usuario in $Usuarios)
{
    Write-Host "Usuario          : " -NoNewline -ForegroundColor DarkMagenta
    Write-Host $Usuario.Name -ForegroundColor Cyan

    Write-Host "Estado           : " -NoNewline -ForegroundColor DarkMagenta

    if ($Usuario.Enabled)
    {
        Write-Host "Habilitado" -ForegroundColor Green
    }
    else
    {
        Write-Host "Deshabilitado" -ForegroundColor Red
    }

    Write-Host "Administrador    : " -NoNewline -ForegroundColor DarkMagenta

    if ($Administradores.Name -contains $Usuario.Name)
    {
        Write-Host "Sí" -ForegroundColor Green
    }
    else
    {
        Write-Host "No" -ForegroundColor Yellow
    }

    Write-Host "Último inicio   : " -NoNewline -ForegroundColor DarkMagenta

    if ($Usuario.LastLogon)
    {
        Write-Host $Usuario.LastLogon -ForegroundColor Cyan
    }
    else
    {
        Write-Host "Nunca" -ForegroundColor Yellow
    }

    Write-Host "----------------------------------------" -ForegroundColor DarkGray
}


Write-Host ""
Read-Host "Pulsa ENTER para finalizar"