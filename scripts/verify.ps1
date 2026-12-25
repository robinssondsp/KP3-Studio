#Requires -Version 7.0
<#
.SYNOPSIS
    Verifica la integridad estructural, binaria, documental y de checksums de KP3-Studio.
.PARAMETER UpdateChecksums
    Regenera manifests/checksums.sha256 a partir de los activos declarados en studio.manifest.json.
#>
[CmdletBinding()]
param(
    [switch]$UpdateChecksums
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$manifestPath = Join-Path $repoRoot 'manifests/studio.manifest.json'
$checksumsPath = Join-Path $repoRoot 'manifests/checksums.sha256'

$failures = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()

function Add-Failure {
    param([string]$Message)
    $failures.Add($Message)
    Write-Host "[FAIL] $Message" -ForegroundColor Red
}

function Add-Pass {
    param([string]$Message)
    Write-Host "[PASS] $Message" -ForegroundColor Green
}

function Add-Info {
    param([string]$Message)
    Write-Host "[INFO] $Message" -ForegroundColor Cyan
}

function Add-Warn {
    param([string]$Message)
    $warnings.Add($Message)
    Write-Host "[WARN] $Message" -ForegroundColor Yellow
}

function Test-VoicemeeterXml {
    param([string]$FilePath)
    $raw = [System.IO.File]::ReadAllText($FilePath)
    $normalized = $raw
    $duplicateTagPattern = '<VoiceMeeterParameters>\s*<VoiceMeeterParameters>'
    if ([regex]::IsMatch($raw, $duplicateTagPattern)) {
        Add-Warn "XML Voicemeeter con etiqueta <VoiceMeeterParameters> duplicada (quirk conocido): $FilePath"
        $normalized = [regex]::Replace($raw, $duplicateTagPattern, '<VoiceMeeterParameters>', 1)
    }
    $null = [xml]$normalized
}

# 1. Manifiesto JSON
if (-not (Test-Path -LiteralPath $manifestPath)) {
    Add-Failure "No existe manifests/studio.manifest.json"
    exit 1
}

try {
    $manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
    Add-Pass "Manifiesto JSON válido: $($manifest.project) v$($manifest.version) ($($manifest.mode))"
} catch {
    Add-Failure "manifests/studio.manifest.json inválido: $($_.Exception.Message)"
    exit 1
}

# 2. Activos protegidos y cabeceras binarias / XML
$computedLines = [System.Collections.Generic.List[string]]::new()
foreach ($asset in $manifest.protectedAssets) {
    $relPath = [string]$asset.path
    $fullPath = Join-Path $repoRoot ($relPath -replace '/', [IO.Path]::DirectorySeparatorChar)

    if (-not (Test-Path -LiteralPath $fullPath)) {
        Add-Failure "Falta activo protegido: $relPath"
        continue
    }

    $fileInfo = Get-Item -LiteralPath $fullPath
    if ($fileInfo.Length -le 0) {
        Add-Failure "Activo protegido vacío: $relPath"
        continue
    }

    if ($asset.PSObject.Properties['magicAscii'] -and $asset.magicAscii) {
        $expectedMagic = [string]$asset.magicAscii
        $byteCount = $expectedMagic.Length
        $stream = [System.IO.File]::OpenRead($fullPath)
        try {
            $buffer = New-Object byte[] $byteCount
            $read = $stream.Read($buffer, 0, $byteCount)
            $actualMagic = [System.Text.Encoding]::ASCII.GetString($buffer, 0, $read)
        } finally {
            $stream.Dispose()
        }
        if ($actualMagic -ne $expectedMagic) {
            Add-Failure "Cabecera inválida en $relPath (esperada='$expectedMagic', actual='$actualMagic')"
            continue
        }
        Add-Pass "Cabecera binaria OK ($actualMagic): $relPath ($($fileInfo.Length) bytes)"
    }

    if ($asset.kind -eq 'voicemeeter-profile') {
        try {
            Test-VoicemeeterXml -FilePath $fullPath
            Add-Pass "Perfil Voicemeeter XML parseable: $relPath"
        } catch {
            Add-Failure "XML Voicemeeter inválido en ${relPath}: $($_.Exception.Message)"
            continue
        }
    }

    $hash = (Get-FileHash -LiteralPath $fullPath -Algorithm SHA256).Hash.ToLowerInvariant()
    $computedLines.Add("$hash  $relPath")
}

# 3. Checksums SHA-256
if ($UpdateChecksums) {
    if ($failures.Count -gt 0) {
        Add-Failure "No se actualizaron checksums porque hubo errores previos."
        exit 1
    }
    $content = ($computedLines -join "`n") + "`n"
    [System.IO.File]::WriteAllText($checksumsPath, $content, [System.Text.UTF8Encoding]::new($false))
    Add-Pass "Actualizado manifests/checksums.sha256 ($($computedLines.Count) entradas)"
} else {
    if (-not (Test-Path -LiteralPath $checksumsPath)) {
        Add-Failure "No existe manifests/checksums.sha256 (ejecuta ./scripts/verify.ps1 -UpdateChecksums)"
    } else {
        $expectedMap = @{}
        foreach ($line in Get-Content -LiteralPath $checksumsPath -Encoding UTF8) {
            $trimmed = $line.Trim()
            if (-not $trimmed) { continue }
            if ($trimmed -match '^([0-9a-fA-F]{64})\s+\*?(.+)$') {
                $expectedMap[$Matches[2].Replace('\', '/')] = $Matches[1].ToLowerInvariant()
            } else {
                Add-Failure "Línea inválida en checksums.sha256: $trimmed"
            }
        }
        foreach ($entry in $computedLines) {
            $parts = $entry -split '  ', 2
            $actualHash = $parts[0]
            $relPath = $parts[1]
            if (-not $expectedMap.ContainsKey($relPath)) {
                Add-Failure "Falta checksum en manifests/checksums.sha256 para: $relPath"
            } elseif ($expectedMap[$relPath] -ne $actualHash) {
                Add-Failure "Checksum no coincide para $relPath (esperado=$($expectedMap[$relPath]), actual=$actualHash)"
            } else {
                Add-Pass "SHA-256 OK: $relPath"
            }
        }
    }
}

# 4. Higiene Git: sin archivos rastreados en **/Backup/
$gitCmd = Get-Command git -ErrorAction SilentlyContinue
if ($gitCmd) {
    $trackedBackups = & $gitCmd.Source -C $repoRoot ls-files -- '*Backup/*' '*/Backup/*'
    if ($trackedBackups) {
        Add-Failure "Se detectaron archivos rastreados dentro de Backup/: $($trackedBackups -join ', ')"
    } else {
        Add-Pass "Sin archivos rastreados en carpetas Backup/"
    }
} else {
    Add-Info "Git no disponible; se omite comprobación de archivos rastreados."
}

# 5. Documentación sin archivos vacíos y con enlaces relativos válidos
$mdFiles = @()
$readmeFile = Join-Path $repoRoot 'README.md'
if (Test-Path -LiteralPath $readmeFile) { $mdFiles += Get-Item -LiteralPath $readmeFile }
$docsDir = Join-Path $repoRoot 'docs'
if (Test-Path -LiteralPath $docsDir) {
    $mdFiles += Get-ChildItem -LiteralPath $docsDir -Recurse -File -Filter '*.md'
}

$linkErrors = 0
foreach ($md in $mdFiles) {
    $relMd = [IO.Path]::GetRelativePath($repoRoot, $md.FullName).Replace('\', '/')
    if ($md.Length -le 0) {
        Add-Failure "Archivo Markdown vacío: $relMd"
        continue
    }
    $text = [System.IO.File]::ReadAllText($md.FullName)

    # Detectar <img> mal cerrado
    if ([regex]::IsMatch($text, '<img\b[^>]*<')) {
        Add-Failure "Etiqueta <img> mal formada en $relMd"
        $linkErrors++
    }

    $targets = [System.Collections.Generic.List[string]]::new()
    # Ignorar bloques de código fenced
    $stripped = [regex]::Replace($text, '(?s)```.*?```', '')
    foreach ($m in [regex]::Matches($stripped, '\[[^\]]+\]\(([^)#]+)(?:#[^)]*)?\)')) {
        $targets.Add($m.Groups[1].Value.Trim())
    }
    foreach ($m in [regex]::Matches($stripped, '<img\b[^>]*src="([^"]+)"')) {
        $targets.Add($m.Groups[1].Value.Trim())
    }

    foreach ($target in $targets) {
        if ($target -match '^(https?://|mailto:|data:)') { continue }
        $resolved = Join-Path $md.DirectoryName ($target -replace '/', [IO.Path]::DirectorySeparatorChar)
        if (-not (Test-Path -LiteralPath $resolved)) {
            Add-Failure "Enlace roto en ${relMd}: $target"
            $linkErrors++
        }
    }
}
if ($linkErrors -eq 0) {
    Add-Pass "Enlaces relativos, <img> y contenido no vacío OK ($($mdFiles.Count) archivos Markdown)"
}

# 6. Presupuesto de tamaño de imágenes
$budgetKB = [int]$manifest.imageBudgetKB
$assetsDir = Join-Path $repoRoot 'docs/assets'
if (Test-Path -LiteralPath $assetsDir) {
    $images = Get-ChildItem -LiteralPath $assetsDir -Recurse -File -Include '*.png', '*.jpg', '*.jpeg', '*.webp'
    foreach ($img in $images) {
        $sizeKB = [math]::Round($img.Length / 1KB, 1)
        $relImg = [IO.Path]::GetRelativePath($repoRoot, $img.FullName).Replace('\', '/')
        if ($sizeKB -gt $budgetKB) {
            Add-Failure "Imagen supera el presupuesto (${budgetKB} KB): $relImg (${sizeKB} KB)"
        } else {
            Add-Pass "Imagen dentro del presupuesto (${budgetKB} KB): $relImg (${sizeKB} KB)"
        }
    }
}

Write-Host ""
Write-Host "Resumen: $($failures.Count) errores, $($warnings.Count) advertencias."
if ($failures.Count -gt 0) {
    exit 1
}
exit 0
