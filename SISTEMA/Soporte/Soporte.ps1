# ==================================
# HERRAMIENTAS IT
# Versión: 2.0
# Autora: Beatriz Lama
# ==================================

do
{
    Clear-Host

    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "            HERRAMIENTAS IT" -ForegroundColor Green
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host ""

    Write-Host "1. Ver direccion IP" -ForegroundColor Yellow
    Write-Host "2. Ver usuario actual" -ForegroundColor Yellow
    Write-Host "3. Ver nombre del equipo" -ForegroundColor Yellow
    Write-Host "4. Reiniciar servicio de impresion" -ForegroundColor Yellow
    Write-Host "5. Vaciar cache DNS" -ForegroundColor Yellow
    Write-Host "6. Abrir Panel de control" -ForegroundColor Yellow
    Write-Host "7. Ver informacion de discos" -ForegroundColor Yellow
    Write-Host "8. Ver uso de memoria RAM" -ForegroundColor Yellow
    Write-Host "9. Salir" -ForegroundColor Red

    Write-Host ""

    $Opcion = Read-Host "Seleccione una opcion"

    Clear-Host

    switch ($Opcion)
    {

        "1"
        {
            Write-Host "DIRECCION IP" -ForegroundColor Green
            Write-Host "-------------" -ForegroundColor Cyan
            Write-Host ""

            Get-NetIPAddress -AddressFamily IPv4 |
            Where-Object {$_.InterfaceAlias -notlike "*Loopback*"} |
            Format-Table IPAddress, InterfaceAlias
        }

        "2"
        {
            Write-Host "USUARIO ACTUAL" -ForegroundColor Green
            Write-Host "---------------" -ForegroundColor Cyan
            Write-Host ""

            Write-Host $env:USERNAME -ForegroundColor Yellow
        }

        "3"
        {
            Write-Host "NOMBRE DEL EQUIPO" -ForegroundColor Green
            Write-Host "-----------------" -ForegroundColor Cyan
            Write-Host ""

            Write-Host $env:COMPUTERNAME -ForegroundColor Yellow
        }

        "4"
        {
            Write-Host "REINICIANDO SERVICIO..." -ForegroundColor Yellow
            Write-Host ""

            Restart-Service Spooler

            Write-Host "Servicio reiniciado correctamente." -ForegroundColor Green
        }

        "5"
        {
            Write-Host "VACIANDO CACHE DNS..." -ForegroundColor Yellow
            Write-Host ""

            ipconfig /flushdns

            Write-Host ""
            Write-Host "Cache DNS eliminada correctamente." -ForegroundColor Green
        }

        "6"
        {
            Write-Host "ABRIENDO PANEL DE CONTROL..." -ForegroundColor Yellow
            Write-Host ""

            control.exe
        }

        "7"
        {
            Write-Host "INFORMACION DE DISCOS" -ForegroundColor Green
            Write-Host "---------------------" -ForegroundColor Cyan
            Write-Host ""

            Get-Volume |
            Format-Table DriveLetter, FileSystemType, SizeRemaining, Size
        }

        "8"
        {
            Write-Host "USO DE MEMORIA RAM" -ForegroundColor Green
            Write-Host "------------------" -ForegroundColor Cyan
            Write-Host ""

            $RAM = Get-CimInstance Win32_OperatingSystem

            $RAMTotal = [math]::Round($RAM.TotalVisibleMemorySize / 1MB,2)
            $RAMLibre = [math]::Round($RAM.FreePhysicalMemory / 1MB,2)
            $RAMUsada = [math]::Round($RAMTotal - $RAMLibre,2)
            $UsoRAM = [math]::Round(($RAMUsada / $RAMTotal) * 100,0)

            Write-Host "RAM utilizada : " -NoNewline -ForegroundColor DarkMagenta

            if ($UsoRAM -lt 70)
            {
                Write-Host "$UsoRAM %" -ForegroundColor Green
            }
            elseif ($UsoRAM -lt 90)
            {
                Write-Host "$UsoRAM %" -ForegroundColor Yellow
            }
            else
            {
                Write-Host "$UsoRAM %" -ForegroundColor Red
            }
        }

        "9"
        {
            Write-Host ""
            Write-Host "Hasta pronto." -ForegroundColor Green
        }

        Default
        {
            Write-Host "Opcion no valida." -ForegroundColor Red
        }
    }

    if ($Opcion -ne "9")
    {
        Write-Host ""
        Read-Host "Pulse ENTER para volver al menu"
    }

}
while ($Opcion -ne "9")