Clear-Host

# ==================================
# CONECTIVIDAD DE RED
# Versión: 1.0
# Autora: Beatriz Lama
# ==================================

$Adaptador = Get-NetIPConfiguration | Where-Object {$_.Ipv4DefaultGateway -ne $null} | Select-Object -First 1

if (-not $Adaptador)
{
    Write-Host "No se encontró ningún adaptador"
    exit
}

$PEnlace = $Adaptador.Ipv4DefaultGateway.NextHop
$IPv4 = $Adaptador.IPv4Address.IPAddress
$DNS = $Adaptador.DNSServer.ServerAddresses -join ", "
$Alias = $Adaptador.InterfaceAlias

Write-Host "Equipo          : $env:COMPUTERNAME"
Write-Host "Usuario         : $env:USERNAME"
Write-Host "Fecha           : $(Get-Date)"
Write-Host "Adaptador       : $Alias"
Write-Host "IPv4            : $IPv4"
Write-Host "Puerta de enlace: $PEnlace"
Write-Host "DNS             : $DNS"
Write-Host ""

function Test-ping 
{
    param(
        [string]$Destino,
        [string]$Nombre
    )
     $Ping = Test-Connection -ComputerName $Destino -Count 2 -Quiet

     if ($Ping)
     {
        $Tiempo = (Test-Connection $Destino -Count 1).ResponseTime
        
        Write-Host ("{0,-25}" -f $Nombre) -NoNewline
        Write-Host "OK ($Tiempo ms)"
     }
     else 
     {
        Write-Host ("{0,-25}" -f $Nombre) -NoNewline
        Write-Host "ERROR"
     }
}

Write-Host "========== PING ===========" -ForegroundColor Yellow

Test-Ping $PEnlace "Puerta de Enlace"
Test-Ping "8.8.8.8" "Google DNS"
Test-Ping "1.1.1.1" "Cloudflare DNS"
Test-Ping "google.com" "google.com"
Test-Ping "microsoft.com" "microsoft.com"

Write-Host ""

Write-Host "========== DNS ===========" -ForegroundColor Yellow

try {

    Resolve-DnsName google.com -ErrorAction Stop | Out-Null
    Write-Host "Resolución DNS............. OK" -ForegroundColor Green

}
catch {

    Write-Host "Resolución DNS............. ERROR" -ForegroundColor Red

}

Write-Host ""

Write-Host "========== PUERTOS ==========" -ForegroundColor Yellow

function Test-Port {

    param(
        [string]$Servidor,
        [int]$Puerto
    )

    $Cliente = New-Object System.Net.Sockets.TcpClient

    try {
        $Cliente.Connect($Servidor, $Puerto)

        Write-Host ("{0}:{1}" -f $Servidor,$Puerto).PadRight(30) -NoNewline
        Write-Host "ABIERTO" -ForegroundColor Green
    }
    catch {
        Write-Host ("{0}:{1}" -f $Servidor,$Puerto).PadRight(30) -NoNewline
        Write-Host "CERRADO" -ForegroundColor Red
    }
    finally {
        $Cliente.Dispose()
    }
}

Test-Port "google.com" 443
Test-Port "google.com" 80
Test-Port "microsoft.com" 443

Write-Host ""

Write-Host "========== ADAPTADOR ==========" -ForegroundColor Yellow

Get-NetAdapter |
Where-Object Status -eq "Up" |
Select-Object Name,
              Status,
              LinkSpeed,
              MacAddress |
Format-Table -AutoSize

Write-Host ""

Write-Host "========== RUTA POR DEFECTO ==========" -ForegroundColor Yellow

Get-NetRoute -DestinationPrefix "0.0.0.0/0" |
Select-Object DestinationPrefix,
              NextHop,
              InterfaceAlias |
Format-Table -AutoSize

Write-Host ""

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Diagnóstico finalizado."
Write-Host "==========================================" -ForegroundColor Cyan


