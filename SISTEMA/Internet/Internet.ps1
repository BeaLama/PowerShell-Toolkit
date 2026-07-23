Clear-Host

# ==================================
# COMPROBACIÓN DE INTERNET
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

$Google = "google.com"
$DNS = "8.8.8.8"

$PEnlace = (Get-NetRoute -DestinationPrefix "0.0.0.0/0" | Sort-Object RouteMetric | Select-Object -First 1).NextHop

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "         COMPROBACION DE INTERNET         " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "CONECTIVIDAD" -ForegroundColor Yellow
Write-Host "------------" -ForegroundColor DarkYellow

Write-Host "Ping a Google           : "  -NoNewline -ForegroundColor DarkMagenta
if (Test-Connection $Google -Count 2 -Quiet)
{
    Write-Host " OK" -ForegroundColor Green
}
else
{
    Write-Host " ERROR" -ForegroundColor Red
}

#---------------------------------------------------------

Write-Host "Ping a Puerta de Enlace :"  -NoNewline -ForegroundColor DarkMagenta
if (Test-Connection $PEnlace -Count 2 -Quiet)
{
    Write-Host " OK" -ForegroundColor Green
}
else 
{
    Write-Host " ERROR" -ForegroundColor Red
} 

#---------------------------------------------------------

Write-Host "Ping DNS                :"  -NoNewline -ForegroundColor DarkMagenta
if (Test-Connection $DNS -Count 2 -Quiet)
{
    Write-Host " OK" -ForegroundColor Green
}
else 
{
    Write-Host " ERROR" -ForegroundColor Red
}

Write-Host ""

Write-Host "SERVICIOS" -ForegroundColor Yellow
Write-Host "---------" -ForegroundColor DarkYellow

Write-Host "Resolucion DNS  : " -NoNewline -ForegroundColor DarkMagenta

if (Resolve-DnsName google.com -ErrorAction SilentlyContinue)
{
    Write-Host "OK" -ForegroundColor Green
}
else
{
    Write-Host "ERROR" -ForegroundColor Red
}

# HTTPS

Write-Host "Conexion HTTPS  : " -NoNewline -ForegroundColor DarkMagenta

#--------------------------------------------------------------------------------------------

if (Invoke-WebRequest "https://www.google.com" -UseBasicParsing -ErrorAction SilentlyContinue)
{
    Write-Host "OK" -ForegroundColor Green
}
else
{
    Write-Host "ERROR" -ForegroundColor Red
}

Write-Host ""

Read-Host "Pulse ENTER para finalizar"