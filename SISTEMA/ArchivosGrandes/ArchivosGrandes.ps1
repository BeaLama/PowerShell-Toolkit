Clear-Host

# ==================================
# ARCHIVOS PESADOS
# Versión: 1.1
# Autora: Beatriz Lama
# ==================================

# Tamaño mínimo (500 MB)

$Tamanominimo = 500MB

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "         ARCHIVO PESADO ENCONTRADO       " -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Buscando archivos más pesados de 500 MB..." -ForegroundColor Yellow
Write-Host "Por favor espera..." -ForegroundColor DarkYellow
Write-Host ""

$Archivo = Get-ChildItem $env:USERPROFILE -File -Recurse -ErrorAction SilentlyContinue |
Where-Object { $_.Length -ge $Tamanominimo } |
Sort-Object Length -Descending

if ($Archivo.Count -eq 0)
{
    Write-Host "No se encontraron archivos de más de 500 MB." -ForegroundColor Green
}
else
{
    Write-Host "Archivo encontrado: $($Archivo.Count)" -ForegroundColor Green
    Write-Host ""

    foreach ($File in $Archivo)
    {
        $SizeGB = [math]::Round($Archivo.Length / 1GB,2)

        Write-Host "Nombre del archivo : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host $Archivo.Name -ForegroundColor Cyan

        Write-Host "Ruta      : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host $Archivo.FullName -ForegroundColor Cyan

        Write-Host "Tamaño      : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host "$SizeGB GB" -ForegroundColor Cyan

        Write-Host "Última modificación  : " -NoNewline -ForegroundColor DarkMagenta
        Write-Host $Archivo.LastWriteTime -ForegroundColor Cyan

        Write-Host "----------------------------------------" -ForegroundColor DarkGray
    }
}

Write-Host ""
Read-Host "Presionta ENTER para salir"