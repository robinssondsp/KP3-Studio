#Requires -Version 7.0
#Requires -Modules @{ ModuleName = 'Pester'; ModuleVersion = '5.0.0' }

BeforeAll {
    $script:RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
    $script:ManifestPath = Join-Path $script:RepoRoot 'manifests/studio.manifest.json'
    $script:Manifest = Get-Content -LiteralPath $script:ManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
}

Describe 'KP3-Studio v2 Foundation Integrity' {
    It 'has a valid studio manifest targeting laptop-first mode at 48 kHz' {
        $script:Manifest.project | Should -Be 'KP3-Studio'
        $script:Manifest.mode | Should -Be 'laptop-first'
        $script:Manifest.sampleRateHz | Should -Be 48000
    }

    It 'contains all required protected assets with expected binary headers' {
        foreach ($asset in $script:Manifest.protectedAssets) {
            $fullPath = Join-Path $script:RepoRoot ($asset.path -replace '/', [IO.Path]::DirectorySeparatorChar)
            Test-Path -LiteralPath $fullPath | Should -BeTrue -Because "asset $($asset.path) must exist"
            (Get-Item -LiteralPath $fullPath).Length | Should -BeGreaterThan 0

            if ($asset.PSObject.Properties['magicAscii'] -and $asset.magicAscii) {
                $expected = [string]$asset.magicAscii
                $bytes = [System.IO.File]::ReadAllBytes($fullPath)[0..($expected.Length - 1)]
                $actual = [System.Text.Encoding]::ASCII.GetString($bytes)
                $actual | Should -Be $expected -Because "$($asset.path) must keep its binary magic header"
            }
        }
    }

    It 'keeps all docs/assets images within the configured size budget' {
        $budgetKB = [int]$script:Manifest.imageBudgetKB
        $images = Get-ChildItem -LiteralPath (Join-Path $script:RepoRoot 'docs/assets') -Recurse -File -Include '*.png', '*.jpg', '*.jpeg', '*.webp'
        $images.Count | Should -BeGreaterThan 0
        foreach ($img in $images) {
            ($img.Length / 1KB) | Should -BeLessOrEqual $budgetKB -Because "$($img.Name) must fit within budget"
        }
    }

    It 'has no empty markdown files under docs/' {
        $docs = Get-ChildItem -LiteralPath (Join-Path $script:RepoRoot 'docs') -Recurse -File -Filter '*.md'
        $docs.Count | Should -BeGreaterOrEqual 8
        foreach ($doc in $docs) {
            $doc.Length | Should -BeGreaterThan 0 -Because "$($doc.Name) must not be an empty placeholder"
        }
    }

    It 'passes scripts/verify.ps1 with exit code 0' {
        & (Join-Path $script:RepoRoot 'scripts/verify.ps1')
        $LASTEXITCODE | Should -Be 0
    }
}
