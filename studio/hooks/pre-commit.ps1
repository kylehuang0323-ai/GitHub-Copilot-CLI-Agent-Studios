[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Write-HookError {
    param([string]$Message)
    Write-Host "[pre-commit] $Message" -ForegroundColor Red
}

function Write-HookWarn {
    param([string]$Message)
    Write-Host "[pre-commit] $Message" -ForegroundColor Yellow
}

function Get-RepoRoot {
    $root = git rev-parse --show-toplevel 2>$null
    if (-not $root) {
        throw 'Not inside a git repository.'
    }
    return $root.Trim()
}

function Get-StagedFiles {
    git diff --cached --name-only --diff-filter=ACMR | Where-Object { $_ -and $_.Trim() }
}

function Get-AddedLines {
    param([string]$RelativePath)

    $lines = git diff --cached --unified=0 -- $RelativePath
    foreach ($line in $lines) {
        if ($line.StartsWith('+++') -or $line.StartsWith('@@')) { continue }
        if ($line.StartsWith('+')) {
            $line.Substring(1)
        }
    }
}

function Test-JsonFile {
    param([string]$FullPath)

    if (-not (Test-Path $FullPath)) { return $true }
    try {
        Get-Content -Path $FullPath -Raw | ConvertFrom-Json | Out-Null
        return $true
    }
    catch {
        Write-HookError "Invalid JSON: $FullPath`n$($_.Exception.Message)"
        return $false
    }
}

function Test-YamlFile {
    param([string]$FullPath)

    if (-not (Test-Path $FullPath)) { return $true }

    $yamlCommand = Get-Command ConvertFrom-Yaml -ErrorAction SilentlyContinue
    if ($yamlCommand) {
        try {
            Get-Content -Path $FullPath -Raw | ConvertFrom-Yaml | Out-Null
            return $true
        }
        catch {
            Write-HookError "Invalid YAML: $FullPath`n$($_.Exception.Message)"
            return $false
        }
    }

    $python = Get-Command python -ErrorAction SilentlyContinue
    if ($python) {
        & $python.Source -c "import sys, pathlib; import yaml; yaml.safe_load(pathlib.Path(sys.argv[1]).read_text(encoding='utf-8'))" $FullPath 2>$null
        if ($LASTEXITCODE -eq 0) {
            return $true
        }
    }

    Write-HookWarn "YAML validator unavailable; skipping YAML validation for $FullPath. Install PowerShell 7+ or PyYAML to enable it."
    return $true
}

function Test-TodoFormat {
    param([string]$RelativePath)

    $todoRegex = 'TODO\(([^,]+),\s*(\d{4}-\d{2}-\d{2})\):'
    $valid = $true

    foreach ($line in Get-AddedLines -RelativePath $RelativePath) {
        if ($line -match 'TODO' -and $line -notmatch $todoRegex) {
            Write-HookError "TODO format violation in ${RelativePath}: '$line'"
            Write-Host 'Expected format: TODO(owner, YYYY-MM-DD): description' -ForegroundColor DarkYellow
            $valid = $false
        }
    }

    return $valid
}

function Test-Secrets {
    param([string]$RelativePath)

    $patterns = @(
        '(?i)(api[_-]?key|secret|token|password)\s*[:=]\s*["''][^"'']{8,}["'']',
        'AKIA[0-9A-Z]{16}',
        'gh[pousr]_[A-Za-z0-9]{20,}',
        'xox[baprs]-[A-Za-z0-9-]{10,}',
        '-----BEGIN (RSA|DSA|EC|OPENSSH|PGP) PRIVATE KEY-----'
    )

    $valid = $true
    foreach ($line in Get-AddedLines -RelativePath $RelativePath) {
        foreach ($pattern in $patterns) {
            if ($line -match $pattern) {
                Write-HookError "Potential hardcoded secret detected in ${RelativePath}: '$line'"
                $valid = $false
                break
            }
        }
    }

    return $valid
}

function Test-HasMatchingTestFile {
    param(
        [string]$RepoRoot,
        [string]$RelativePath
    )

    $sourceExtensions = @('.js', '.jsx', '.ts', '.tsx', '.py', '.go', '.cs', '.java')
    $extension = [System.IO.Path]::GetExtension($RelativePath)
    if ($sourceExtensions -notcontains $extension) { return $true }
    if ($RelativePath -match '(^|[\\/])(test|tests|__tests__)([\\/]|$)' -or $RelativePath -match '(\.test\.|\.spec\.|_test\.)') {
        return $true
    }

    $status = git diff --cached --name-status --diff-filter=A -- $RelativePath
    if (-not $status) { return $true }

    $fileName = [System.IO.Path]::GetFileNameWithoutExtension($RelativePath)
    $dirName = Split-Path -Path $RelativePath -Parent
    $candidates = @(
        "$fileName.test$extension",
        "$fileName.spec$extension",
        "$fileName`_test$extension",
        "$fileName.Tests$extension"
    )

    $searchRoots = @($RepoRoot)
    if ($dirName) {
        $searchRoots += (Join-Path $RepoRoot $dirName)
    }

    foreach ($root in $searchRoots | Select-Object -Unique) {
        if (-not (Test-Path $root)) { continue }
        foreach ($candidate in $candidates) {
            $match = Get-ChildItem -Path $root -Recurse -File -ErrorAction SilentlyContinue |
                Where-Object { $_.Name -eq $candidate -or $_.FullName -match "[\\/](test|tests|__tests__)[\\/].*$([Regex]::Escape($candidate))$" } |
                Select-Object -First 1
            if ($match) { return $true }
        }
    }

    Write-HookWarn "No matching test file found for new source file: $RelativePath"
    return $false
}

$repoRoot = Get-RepoRoot
$stagedFiles = @(Get-StagedFiles)
if ($stagedFiles.Count -eq 0) {
    Write-Host '[pre-commit] No staged files.' -ForegroundColor DarkGray
    exit 0
}

$allGood = $true
foreach ($relativePath in $stagedFiles) {
    $fullPath = Join-Path $repoRoot $relativePath
    if (-not (Test-Secrets -RelativePath $relativePath)) { $allGood = $false }
    if (-not (Test-TodoFormat -RelativePath $relativePath)) { $allGood = $false }

    switch -Regex ([System.IO.Path]::GetExtension($relativePath).ToLowerInvariant()) {
        '^\.json$' { if (-not (Test-JsonFile -FullPath $fullPath)) { $allGood = $false } }
        '^\.(ya?ml)$' { if (-not (Test-YamlFile -FullPath $fullPath)) { $allGood = $false } }
    }

    if (-not (Test-HasMatchingTestFile -RepoRoot $repoRoot -RelativePath $relativePath)) {
        $allGood = $false
    }
}

if (-not $allGood) {
    Write-HookError 'Commit blocked. Fix the issues above or update the hook rules if your project needs different behavior.'
    exit 1
}

Write-Host '[pre-commit] Validation passed.' -ForegroundColor Green
exit 0
