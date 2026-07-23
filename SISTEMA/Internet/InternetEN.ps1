Clear-Host

# ==================================
# INTERNET CHECK
# Version: 1.0
# Author: Beatriz Lama
# ==================================

$Google = "google.com"
$DNS = "8.8.8.8"

$Gateway = (Get-NetRoute -DestinationPrefix "0.0.0.0/0" | Sort-Object RouteMetric | Select-Object -First 1).NextHop

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "              INTERNET CHECK              " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "CONECTIVITY" -ForegroundColor Yellow
Write-Host "------------" -ForegroundColor DarkYellow

Write-Host "Google Ping       : "  -NoNewline -ForegroundColor DarkMagenta
if (Test-Connection $Google -Count 2 -Quiet)
{
    Write-Host " OK" -ForegroundColor Green
}
else
{
    Write-Host " ERROR" -ForegroundColor Red
}

#---------------------------------------------------------

Write-Host "Gateway Ping      :"  -NoNewline -ForegroundColor DarkMagenta
if (Test-Connection $Gateway -Count 2 -Quiet)
{
    Write-Host " OK" -ForegroundColor Green
}
else 
{
    Write-Host " ERROR" -ForegroundColor Red
} 

#---------------------------------------------------------

Write-Host "DNS Ping          :"  -NoNewline -ForegroundColor DarkMagenta
if (Test-Connection $DNS -Count 2 -Quiet)
{
    Write-Host " OK" -ForegroundColor Green
}
else 
{
    Write-Host " ERROR" -ForegroundColor Red
}

Write-Host ""

Write-Host "SERVICES" -ForegroundColor Yellow
Write-Host "---------" -ForegroundColor DarkYellow

Write-Host "DNS Resolution    : " -NoNewline -ForegroundColor DarkMagenta

if (Resolve-DnsName google.com -ErrorAction SilentlyContinue)
{
    Write-Host "OK" -ForegroundColor Green
}
else
{
    Write-Host "ERROR" -ForegroundColor Red
}

# HTTPS

Write-Host "HTTPS Connection  : " -NoNewline -ForegroundColor DarkMagenta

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

Read-Host "Press ENTER to exit"