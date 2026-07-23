Clear-Host

# ==================================
# ESTADO DE MICROSOFT DEFENDER
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

$Defender = Get-MpComputerStatus

Write-Host ""
Write-Host "==========================================" -f Cyan
Write-Host "       ESTADO DE MICROSOFT DEFENDER       " -f Green
Write-Host "==========================================" -f Cyan
Write-Host ""

Write-Host "INFORMACIÓN DE SEGURIDAD" -f Yellow
Write-Host "------------------------" -f DarkYellow
Write-Host ""

Write-Host "Antivirus                  : " -NoNewline -f DarkMagenta

if ($Defender.AntivirusEnabled)
{
    Write-Host "Habilitado" -f Green
}
else 
{
    Write-Host "Deshabilitado" -f Red
}

Write-Host ""

Write-Host "Protección en tiempo real  : " -NoNewline -f DarkMagenta

if ($Defender.RealTimeProtectionEnabled)
{
    Write-Host "Habilitada" -f Green
}
else 
{
    Write-Host "Deshabilitada" -f Red
}

Write-Host ""

Write-Host "Protección en la nube      : " -NoNewline -f DarkMagenta

if ($Defender.IoavProtectionEnabled)
{
    Write-Host "Habilitada" -f Green
}
else 
{
    Write-Host "Deshabilitada" -f Red
}

Write-Host ""

Write-Host "Motor Antivirus            : "-NoNewline -f DarkMagenta
Write-Host $Defender.AMEngineVersion -f Cyan

Write-Host "Versión de firmas          : " -NoNewline -f DarkMagenta
Write-Host $Defender.AntispywareSignatureVersion -f Cyan

Write-Host "Última actualización       : " -NoNewline -f DarkMagenta
Write-Host $Defender.AntispywareSignatureLastUpdated -f Cyan

Write-Host "Último análisis            : " -NoNewline -f DarkMagenta
Write-Host $Defender.QuickScanEndTime -f Cyan

Write-Host ""
Read-Host "Pulsa ENTER para finalizar"