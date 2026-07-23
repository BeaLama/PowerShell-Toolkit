Clear-Host

# ==================================
# INFORMACIÓN DE RED
# Versión: 1.0
# Autora: Beatriz Lama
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

$PEnlace = Get-NetIPConfiguration |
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

$Estado = $Adaptador.Status

#------------------------------------------------

$DHCP = Get-NetIPInterface |
Where-Object InterfaceAlias -eq $Adaptador.Name

#$DHCP = Get-NetIPInterface

Write-Host ""
Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host "                   INFORMACION DE RED                    " -ForegroundColor Green
Write-Host "=========================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "CONFIGURACION DE RED" -ForegroundColor Yellow
Write-Host "--------------------" -ForegroundColor DarkYellow

Write-Host "IP                : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $IP.IPAddress -ForegroundColor Cyan

Write-Host "MAC               : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Adaptador.MacAddress -ForegroundColor Cyan

Write-Host "Puerta de enlace  : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $PEnlace.IPv4DefaultGateway.NextHop -ForegroundColor Cyan

Write-Host "DNS               : " -NoNewline -ForegroundColor DarkMagenta
Write-Host ($DNS.ServerAddresses -join ", ") -ForegroundColor Cyan

Write-Host "Adaptador         : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Adaptador.Name -ForegroundColor Cyan

Write-Host ""

Write-Host "ESTADO DE LA RED" -ForegroundColor Yellow
Write-Host "----------------" -ForegroundColor DarkYellow

Write-Host "Estado              : " -NoNewline -ForegroundColor DarkMagenta

if ($Estado -eq "UP")
{
    Write-Host "Conectado :)" -ForegroundColor Green
}
else
{
    Write-Host "Desconectado :(" -ForegroundColor Red
}

Write-Host "DHCP                : " -NoNewline -ForegroundColor DarkMagenta

if ($DHCP.dhcp -eq "Enabled")
{
    Write-Host "Habilitado :)" -ForegroundColor Green
}
else
{
    Write-Host "Deshabilitado :(" -ForegroundColor Red
}

Write-Host ""