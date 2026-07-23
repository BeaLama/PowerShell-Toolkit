# ==================================
# IT TOOLS
# Version: 2.0
# Author: Beatriz Lama
# ==================================

do
{
    Clear-Host

    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "              IT TOOLS" -ForegroundColor Green
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host ""

    Write-Host "1. Show IP Address" -ForegroundColor Yellow
    Write-Host "2. Show Current User" -ForegroundColor Yellow
    Write-Host "3. Show Computer Name" -ForegroundColor Yellow
    Write-Host "4. Restart Print Spooler" -ForegroundColor Yellow
    Write-Host "5. Flush DNS Cache" -ForegroundColor Yellow
    Write-Host "6. Open Control Panel" -ForegroundColor Yellow
    Write-Host "7. Show Disk Information" -ForegroundColor Yellow
    Write-Host "8. Show RAM Usage" -ForegroundColor Yellow
    Write-Host "9. Exit" -ForegroundColor Red

    Write-Host ""

    $Option = Read-Host "Select an option"

    Clear-Host

    switch ($Option)
    {

        "1"
        {
            Write-Host "IP ADDRESS" -ForegroundColor Green
            Write-Host "----------" -ForegroundColor Cyan
            Write-Host ""

            Get-NetIPAddress -AddressFamily IPv4 |
            Where-Object {$_.InterfaceAlias -notlike "*Loopback*"} |
            Format-Table IPAddress, InterfaceAlias
        }

        "2"
        {
            Write-Host "CURRENT USER" -ForegroundColor Green
            Write-Host "------------" -ForegroundColor Cyan
            Write-Host ""

            Write-Host $env:USERNAME -ForegroundColor Yellow
        }

        "3"
        {
            Write-Host "COMPUTER NAME" -ForegroundColor Green
            Write-Host "-------------" -ForegroundColor Cyan
            Write-Host ""

            Write-Host $env:COMPUTERNAME -ForegroundColor Yellow
        }

        "4"
        {
            Write-Host "RESTARTING PRINT SPOOLER..." -ForegroundColor Yellow
            Write-Host ""

            Restart-Service Spooler

            Write-Host "Print Spooler restarted successfully." -ForegroundColor Green
        }

        "5"
        {
            Write-Host "FLUSHING DNS CACHE..." -ForegroundColor Yellow
            Write-Host ""

            ipconfig /flushdns

            Write-Host ""
            Write-Host "DNS cache cleared successfully." -ForegroundColor Green
        }

        "6"
        {
            Write-Host "OPENING CONTROL PANEL..." -ForegroundColor Yellow
            Write-Host ""

            control.exe
        }

        "7"
        {
            Write-Host "DISK INFORMATION" -ForegroundColor Green
            Write-Host "----------------" -ForegroundColor Cyan
            Write-Host ""

            Get-Volume |
            Format-Table DriveLetter, FileSystemType, SizeRemaining, Size
        }

        "8"
        {
            Write-Host "RAM USAGE" -ForegroundColor Green
            Write-Host "---------" -ForegroundColor Cyan
            Write-Host ""

            $RAM = Get-CimInstance Win32_OperatingSystem

            $RAMTotal = [math]::Round($RAM.TotalVisibleMemorySize / 1MB,2)
            $RAMLibre = [math]::Round($RAM.FreePhysicalMemory / 1MB,2)
            $RAMUsada = [math]::Round($RAMTotal - $RAMLibre,2)
            $RAMUsage = [math]::Round(($RAMUsada / $RAMTotal) * 100,0)

            Write-Host "RAM Usage : " -NoNewline -ForegroundColor DarkMagenta

            if ($RAMUsage -lt 70)
            {
                Write-Host "$RAMUsage %" -ForegroundColor Green
            }
            elseif ($RAMUsage -lt 90)
            {
                Write-Host "$RAMUsage %" -ForegroundColor Yellow
            }
            else
            {
                Write-Host "$RAMUsage %" -ForegroundColor Red
            }
        }

        "9"
        {
            Write-Host ""
            Write-Host "Goodbye!" -ForegroundColor Green
        }

        Default
        {
            Write-Host "Invalid option." -ForegroundColor Red
        }
    }

    if ($Option -ne "9")
    {
        Write-Host ""
        Read-Host "Press ENTER to return to the menu"
    }

}
while ($Option -ne "9")