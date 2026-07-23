Clear-Host

#==========================================
# COMPUTER INVENTORY TOOL
# Version: 1.0
# Author: Beatriz Lama
#==========================================

# Computer Name
$ComputerName = $env:COMPUTERNAME

# Current User
$CurrentUser = $env:USERNAME

# Manufacturer and Model
$System = Get-CimInstance Win32_ComputerSystem
$Manufacturer = $System.Manufacturer
$Model = $System.Model

# Serial Number
$BIOS = Get-CimInstance Win32_BIOS
$SerialNumber = $BIOS.SerialNumber

# Operating System

$OS = Get-CimInstance Win32_OperatingSystem
$OperatingSystem = $OS.Caption
$OSVersion = $OS.Version

# CPU

$CPU = Get-CimInstance Win32_Processor
$CPUName = $CPU.Name

# Memory

$Memory = Get-CimInstance Win32_ComputerSystem
$RAM = [math]::Round($Memory.TotalPhysicalMemory / 1GB, 2)

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "       COMPUTER INVENTORY TOOL" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "GENERAL INFORMATION" -ForegroundColor Yellow
Write-Host "-------------------" -ForegroundColor DarkYellow

Write-Host "Computer Name    : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $ComputerName -ForegroundColor Cyan

Write-Host "Current User     : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $CurrentUser -ForegroundColor Cyan

Write-Host "Manufacturer     : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Manufacturer -ForegroundColor Cyan

Write-Host "Model            : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $Model -ForegroundColor Cyan

Write-Host "Serial Number    : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $SerialNumber -ForegroundColor Cyan

Write-Host ""

Write-Host "OPERATING SYSTEM" -ForegroundColor Yellow
Write-Host "----------------" -ForegroundColor DarkYellow

Write-Host "Operating System : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $OperatingSystem -ForegroundColor Cyan

Write-Host "Version          : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $OSVersion -ForegroundColor Cyan

Write-Host ""

Write-Host "HARDWARE" -ForegroundColor Yellow
Write-Host "--------" -ForegroundColor DarkYellow

Write-Host "Processor        : " -NoNewline -ForegroundColor DarkMagenta
Write-Host $CPUName -ForegroundColor Cyan

Write-Host "Memory           : " -NoNewline -ForegroundColor DarkMagenta
Write-Host "$RAM GB" -ForegroundColor Cyan

Write-Host ""