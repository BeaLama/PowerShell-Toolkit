Clear-Host

#=========================
# ARCHIVOS SOSPECHOSOS
# Versión: 1.0
# Autora: Beatriz Lama
#=========================

$Rutas = @(
    "$env:USERPROFILE\Downloads",
    "$env:USERPROFILE\Desktop",
    "$env:TEMP"
)

$Extensiones = @(
    "*.exe",
    "*.msi",
    "*.bat",
    "*.cmd",
    "*.vbs",
    "*.js",
    "*.ps1"
)

Write-Host ""
Write-Host "========================================" -f Cyan
Write-Host "    BÚSQUEDA DE ARCHIVOS SOSPECHOSOS    " -f Green
Write-Host "========================================" -f Cyan
Write-Host ""

Write-Host "ARCHIVOS ENCONTRADOS" -f Yellow
Write-Host "--------------------" -f DarkYellow

$Encontrados = $false

foreach ($Ruta in $Rutas)
{
    foreach ($Extension in $Extensiones)
    {
        $Archivos = Get-ChildItem -Path $Ruta -Filter $Extension -File -ErrorAction SilentlyContinue

        foreach ($Archivo in $Archivos)
        {
            $Encontrados = $true

            Write-Host "Nombre     : " -NoNewline
            Write-Host $Archivo.Name

            Write-Host "Ruta       : " -NoNewline
            Write-Host $Archivo.FullName

            Write-Host "Tamaño     : " -NoNewline
            Write-Host ("{0:N2} MB" -f ($Archivo.Length / 1MB))

            Write-Host "Modificado : " -NoNewline
            Write-Host $Archivo.LastWriteTime

            Write-Host "----------------------------------------"
            Write-Host ""
        }
    }
}

if (-not $Encontrados)
{
    Write-Host "No se encontraron archivos para revisar"
}

Write-Host ""
Read-Host "Pulsa ENTER para finalizar"