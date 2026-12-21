# Proyecto: EduTechX
# Script: mover_scripts.ps1
# Descripcion: Trasladar archivos SQL
# Version: 1.0

# Definir las rutas de origen y destino
$origen = Join-Path $PSScriptRoot "SQL"
$destino = Join-Path $PSScriptRoot "UbicacionRemota"

# Verificar que exista la carpeta de origen
if (!(Test-Path $origen)) {
    Write-Host "Error: No existe la carpeta SQL."
    exit
}

# Crear carpeta de destino si no existe
if (!(Test-Path $destino)) {
    New-Item -ItemType Directory -Path $destino | Out-Null
    Write-Host "Carpeta de destino creada."
}

# Buscar archivos SQL
$archivos = Get-ChildItem -Path $origen -Filter "*.sql" -File

if ($archivos.Count -eq 0) {
    Write-Host "No se encontraron archivos SQL."
}
else {
    Write-Host "Iniciando traslado de archivos SQL..."

    foreach ($archivo in $archivos) {
        $rutaDestino = Join-Path $destino $archivo.Name

        if (Test-Path $rutaDestino) {
            Write-Host "Archivo omitido: $($archivo.Name) ya existe."
            continue
        }

        try {
            Move-Item -Path $archivo.FullName -Destination $destino -ErrorAction Stop
            Write-Host "Archivo trasladado: $($archivo.Name)"
        }
        catch {
            Write-Host "Error al trasladar $($archivo.Name): $($_.Exception.Message)"
        }
    }

    Write-Host "Proceso finalizado."
}