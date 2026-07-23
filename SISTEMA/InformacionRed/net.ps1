Clear-Host

# ==================================
# NETWORK INFORMATION
# Version: 1.0
# Author: Beatriz Lama
# ==================================

$IP = Get-NetIPAddress -AddressFamily IPv4 |
Where-Object {
    $_.InterfaceAlias -notlike "*Loopback*" -and
    $_.IPAddress -notlike "169.254.*"
} |
Select-Object -First 1

#------------------------------------------------

#$MAC = Get-NetAdapter

#------------------------------------------------

$Gateway = Get-NetIPConfiguration |
Where-Object IPv4DefaultGateway |
Select-Object -First 1

#------------------------------------------------

$DNS = Get-DnsClientServerAddress -AddressFamily IPv4 |
Where-Object {$_.ServerAddresses}

#------------------------------------------------

$Adaptador = Get-NetAdapter |
Where-Object Status -eq "Up" |
Select-Object -First 1

#------------------------------------------------

$State = $Adaptador.Status

#------------------------------------------------

$DHCP = Get-NetIPInterface |
Where-Object InterfaceAlias -eq $Adaptador.Name

#$DHCP = Get-NetIPInterface

Write-Host ""
Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host "                  NETWORK INFORMATION                    " -ForegroundColor Green
Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "NTEWORK CONFIGURATION" -ForegroundColor Yellow
Write-Host "---------------------" -ForegroundColor DarkYellow

Write-Host "IP                : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $IP.IPAddress -ForegroundColor Cyan

Write-Host "MAC               : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Adaptador.MacAddress -ForegroundColor Cyan

Write-Host "Gateway           : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Gateway.IPv4DefaultGateway.NextHop -ForegroundColor Cyan

Write-Host "DNS               : " -NoNewline -ForegroundColor DarkMagenta
Write-Host ($DNS.ServerAddresses -join ", ") -ForegroundColor Cyan

Write-Host "Adaptador         : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Adaptador.Name -ForegroundColor Cyan

Write-Host ""

Write-Host "NETWORK STATE" -ForegroundColor Yellow
Write-Host "-------------" -ForegroundColor DarkYellow

Write-Host "State              : " -NoNewline -ForegroundColor DarkMagenta

if ($State -eq "UP")
{
    Write-Host "Conected :)" -ForegroundColor Green
}
else
{
    Write-Host "Disconected :()" -ForegroundColor Red
}

Write-Host "DHCP               : " -NoNewline -ForegroundColor DarkMagenta

if ($DHCP.dhcp -eq "Enabled")
{
    Write-Host "Enabled :)" -ForegroundColor Green
}
else
{
    Write-Host "Disabled :(" -ForegroundColor Red
}

Write-Host ""