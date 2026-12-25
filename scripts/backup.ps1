#Requires -Version 7.0
<#
.SYNOPSIS
    Genera una copia de respaldo con marca de tiempo de los activos protegidos de KP3-Studio.
.PARAMETER DestinationDir
    Carpeta destino donde se guardará la copia (se crea una subcarpeta con fecha/hora).
.PARAMETER Apply
    Sin este modificador el script se ejecuta en modo simulación (dry-run).
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$DestinationDir,

    [switch]$Apply
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$manifestPath = Join-Path $repoRoot 'manifests/studio.manifest.json'
$manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json

$stamp = Get-Date -Format 'yyyy-MM-dd_HHmmss'
$backupRoot = Join-Path $DestinationDir "KP3-Studio_$stamp"

Write-Host "Modo: $(if ($Apply) { 'APLICAR COPIA' } else { 'DRY-RUN (usa -Apply para copiar)' })"
Write-Host "Destino: $backupRoot"

foreach ($asset in $manifest.protectedAssets) {
    $relPath = [string]$asset.path
    $src = Join-Path $repoRoot ($relPath -replace '/', [IO.Path]::DirectorySeparatorChar)
    $dst = Join-Path $backupRoot ($relPath -replace '/', [IO.Path]::DirectorySeparatorChar)

    if (-not (Test-Path -LiteralPath $src)) {
        throw "No existe el activo declarado en el manifiesto: $relPath"
    }

    if ($Apply) {
        $parent = Split-Path -Path $dst -Parent
        if (-not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Force -Path $parent | Out-Null
        }
        Copy-Item -LiteralPath $src -Destination $dst -Force
        Write-Host "[COPIED] $relPath -> $dst" -ForegroundColor Green
    } else {
        Write-Host "[DRY-RUN] $relPath -> $dst" -ForegroundColor Cyan
    }
}

$manifestDst = Join-Path $backupRoot 'manifests/studio.manifest.json'
$checksumsSrc = Join-Path $repoRoot 'manifests/checksums.sha256'
$checksumsDst = Join-Path $backupRoot 'manifests/checksums.sha256'

if ($Apply) {
    New-Item -ItemType Directory -Force -Path (Split-Path $manifestDst -Parent) | Out-Null
    Copy-Item -LiteralPath $manifestPath -Destination $manifestDst -Force
    if (Test-Path -LiteralPath $checksumsSrc) {
        Copy-Item -LiteralPath $checksumsSrc -Destination $checksumsDst -Force
    }
    Write-Host "[DONE] Respaldo completado en $backupRoot" -ForegroundColor Green
} else {
    Write-Host "[DRY-RUN] manifests/studio.manifest.json -> $manifestDst" -ForegroundColor Cyan
    if (Test-Path -LiteralPath $checksumsSrc) {
        Write-Host "[DRY-RUN] manifests/checksums.sha256 -> $checksumsDst" -ForegroundColor Cyan
    }
}
