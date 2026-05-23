[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-RepoRoot {
    $root = git rev-parse --show-toplevel 2>$null
    if (-not $root) {
        throw 'Not inside a git repository.'
    }
    return $root.Trim()
}

function New-LauncherFile {
    param(
        [string]$HookPath,
        [string]$ScriptPath
    )

    $content = @(
        '#!/bin/sh',
        ('pwsh -NoProfile -ExecutionPolicy Bypass -File "' + $ScriptPath + '" "$@"'),
        'exit $?'
    ) -join "`n"
    Set-Content -Path $HookPath -Value $content -Encoding Ascii
}

function Install-Hook {
    param(
        [string]$HooksDir,
        [string]$StudioHooksDir,
        [string]$Name
    )

    $targetScript = Join-Path $StudioHooksDir "$Name.ps1"
    if (-not (Test-Path $targetScript)) {
        throw "Hook script not found: $targetScript"
    }

    $ps1Link = Join-Path $HooksDir "$Name.ps1"
    $launcher = Join-Path $HooksDir $Name

    foreach ($path in @($ps1Link, $launcher)) {
        if (Test-Path $path) {
            Remove-Item $path -Force
        }
    }

    try {
        New-Item -ItemType SymbolicLink -Path $ps1Link -Target $targetScript -Force | Out-Null
        Write-Host "Created symlink: $ps1Link -> $targetScript" -ForegroundColor Green
    }
    catch {
        Copy-Item -Path $targetScript -Destination $ps1Link -Force
        Write-Host "Symlink unavailable; copied hook script to $ps1Link" -ForegroundColor Yellow
    }

    New-LauncherFile -HookPath $launcher -ScriptPath $targetScript
    Write-Host "Created launcher: $launcher" -ForegroundColor Green
}

$repoRoot = Get-RepoRoot
$gitDir = git rev-parse --git-dir
$gitPath = if ([System.IO.Path]::IsPathRooted($gitDir)) { $gitDir.Trim() } else { Join-Path $repoRoot $gitDir.Trim() }
$hooksDir = Join-Path $gitPath 'hooks'
$studioHooksDir = Join-Path $repoRoot 'studio\hooks'

if (-not (Test-Path $hooksDir)) {
    New-Item -ItemType Directory -Path $hooksDir | Out-Null
}

Install-Hook -HooksDir $hooksDir -StudioHooksDir $studioHooksDir -Name 'pre-commit'
Install-Hook -HooksDir $hooksDir -StudioHooksDir $studioHooksDir -Name 'pre-push'

Write-Host 'Git hooks installed.' -ForegroundColor Cyan
Write-Host 'Tip: set GIT_HOOK_TEST_CMD or git config hooks.testCommand to customize pre-push tests.' -ForegroundColor DarkCyan
