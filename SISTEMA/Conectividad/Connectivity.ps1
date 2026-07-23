Clear-Host

# ==================================
# NETWORK CONNECTIVITY
# Version: 1.0
# Author: Beatriz Lama
# ==================================

$Adapter = Get-NetIPConfiguration | Where-Object {$_.Ipv4DefaultGateway -ne $null} | Select-Object -First 1

if (-not $Adapter)
{
    Write-Host "No active network adapter found"
    exit
}

$Gateway = $Adapter.Ipv4DefaultGateway.NextHop
$IPv4 = $Adapter.IPv4Address.IPAddress
$DNS = $Adapter.DNSServer.ServerAddresses -join ", "
$Interface = $Adapter.InterfaceAlias

Write-Host "Computer        : $env:COMPUTERNAME"
Write-Host "User            : $env:USERNAME"
Write-Host "Date            : $(Get-Date)"
Write-Host "Adapter         : $Interface"
Write-Host "IPv4            : $IPv4"
Write-Host "Gateway         : $Gateway"
Write-Host "DNS             : $DNS"
Write-Host ""

function Test-ping 
{
    param(
        [string]$Destination,
        [string]$Name
    )
     $Ping = Test-Connection -ComputerName $Destination -Count 2 -Quiet

     if ($Ping)
     {
        $Time = (Test-Connection $Destination -Count 1).ResponseTime
        
        Write-Host ("{0,-25}" -f $Name) -NoNewline
        Write-Host "OK ($Time ms)"
     }
     else 
     {
        Write-Host ("{0,-25}" -f $Name) -NoNewline
        Write-Host "ERROR"
     }
}

Write-Host "========== PING ===========" -ForegroundColor Yellow

Test-Ping $Gateway "Gateway"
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

    Write-Host "DNS Resolution............. ERROR" -ForegroundColor Red

}

Write-Host ""

Write-Host "========== PUERTOS ==========" -ForegroundColor Yellow

function Test-Port {

    param(
        [string]$Server,
        [int]$Port
    )

    $Client = New-Object System.Net.Sockets.TcpClient

    try {
        $Client.Connect($Server, $Port)

        Write-Host ("{0}:{1}" -f $Server,$Port).PadRight(30) -NoNewline
        Write-Host "OPEN" -ForegroundColor Green
    }
    catch {
        Write-Host ("{0}:{1}" -f $Server,$Port).PadRight(30) -NoNewline
        Write-Host "CLOSED" -ForegroundColor Red
    }
    finally {
        $Client.Dispose()
    }
}

Test-Port "google.com" 443
Test-Port "google.com" 80
Test-Port "microsoft.com" 443

Write-Host ""

Write-Host "========== NETWORK ADAPTER ==========" -ForegroundColor Yellow

Get-NetAdapter |
Where-Object Status -eq "Up" |
Select-Object Name,
              Status,
              LinkSpeed,
              MacAddress |
Format-Table -AutoSize

Write-Host ""

Write-Host "========== DEFAULT ROUTE ==========" -ForegroundColor Yellow

Get-NetRoute -DestinationPrefix "0.0.0.0/0" |
Select-Object DestinationPrefix,
              NextHop,
              InterfaceAlias |
Format-Table -AutoSize

Write-Host ""

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Network diagnostic completed successfully."
Write-Host "==========================================" -ForegroundColor Cyan


