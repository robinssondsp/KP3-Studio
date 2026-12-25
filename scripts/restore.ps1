#Requires -Version 7.0
<#
.SYNOPSIS
    Restaura los activos verificados de KP3-Studio hacia una carpeta de trabajo destino.
.PARAMETER TargetDir
    Carpeta destino donde se copiarán los activos del estudio.
.PARAMETER Apply
    Sin este modificador el script se ejecuta en modo simulación (dry-run).
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$TargetDir,

    [switch]$Apply
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$verifyScript = Join-Path $PSScriptRoot 'verify.ps1'

Write-Host "1) Validando integridad antes de restaurar..."
& $verifyScript
if ($LASTEXITCODE -ne 0) {
    throw "La verificación de integridad falló. Se aborta la restauración."
}

$manifest = Get-Content -LiteralPath (Join-Path $repoRoot 'manifests/studio.manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json

Write-Host ""
Write-Host "2) Modo: $(if ($Apply) { 'APLICAR RESTAURACIÓN' } else { 'DRY-RUN (usa -Apply para copiar)' })"
Write-Host "Destino: $TargetDir"

foreach ($asset in $manifest.protectedAssets) {
    $relPath = [string]$asset.path
    $src = Join-Path $repoRoot ($relPath -replace '/', [IO.Path]::DirectorySeparatorChar)
    $dst = Join-Path $TargetDir ($relPath -replace '/', [IO.Path]::DirectorySeparatorChar)

    if ($Apply) {
        $parent = Split-Path -Path $dst -Parent
        if (-not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Force -Path $parent | Out-Null
        }
        Copy-Item -LiteralPath $src -Destination $dst -Force
        Write-Host "[RESTORED] $relPath -> $dst" -ForegroundColor Green
    } else {
        Write-Host "[DRY-RUN] $relPath -> $dst" -ForegroundColor Cyan
    }
}

Write-Host ""
Write-Host "Consulta docs/runbooks/07_Restore.md para los pasos manuales en Windows, Voicemeeter, FL Studio y KP3 Editor."
