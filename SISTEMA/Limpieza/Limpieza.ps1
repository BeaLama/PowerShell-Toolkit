Clear-Host

# ==================================
# LIMPIEZA DEL SISTEMA
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

# Espacio libre antes de la limpieza

$Disco = Get-Volume -DriveLetter C
$EspacioAntes = $Disco.SizeRemaining

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "         LIMPIEZA DEL SISTEMA" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

#-------------------------------------------------------

Write-Host "LIMPIANDO ARCHIVOS TEMPORALES..." -ForegroundColor Yellow

try
{
    Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction Stop

    Write-Host "Archivos temporales eliminados." -ForegroundColor Green
}
catch
{
    Write-Host "No se pudieron eliminar todos los archivos." -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------

Write-Host "LIMPIANDO WINDOWS TEMP..." -ForegroundColor Yellow

try
{
    Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction Stop

    Write-Host "Windows Temp limpiado correctamente." -ForegroundColor Green
}
catch
{
    Write-Host "No fue posible limpiar Windows Temp." -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------

Write-Host "VACIANDO PAPELERA DE RECICLAJE..." -ForegroundColor Yellow

try
{
    Clear-RecycleBin -Force -ErrorAction Stop

    Write-Host "Papelera vaciada correctamente." -ForegroundColor Green
}
catch
{
    Write-Host "No fue posible vaciar la papelera." -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------

Write-Host "VACIANDO CACHE DNS..." -ForegroundColor Yellow

try
{
    ipconfig /flushdns | Out-Null

    Write-Host "Cache DNS eliminada correctamente." -ForegroundColor Green
}
catch
{
    Write-Host "No fue posible vaciar la cache DNS." -ForegroundColor Red
}

Write-Host ""

#-------------------------------------------------------

# Espacio libre después de la limpieza

$Disco = Get-Volume -DriveLetter C
$EspacioDespues = $Disco.SizeRemaining

$AntesGB = [math]::Round($EspacioAntes / 1GB,2)
$DespuesGB = [math]::Round($EspacioDespues / 1GB,2)
$Liberado = [math]::Round(($EspacioDespues - $EspacioAntes) / 1GB,2)

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "              RESUMEN" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Espacio antes      : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$AntesGB GB" -ForegroundColor Cyan

Write-Host "Espacio despues    : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$DespuesGB GB" -ForegroundColor Cyan

Write-Host "Espacio liberado   : " -NoNewline -ForegroundColor DarkMagenta

if ($Liberado -gt 0)
{
    Write-Host "$Liberado GB" -ForegroundColor Green
}
else
{
    Write-Host "$Liberado GB" -ForegroundColor Yellow
}

Write-Host ""
Read-Host "Pulse ENTER para finalizar"