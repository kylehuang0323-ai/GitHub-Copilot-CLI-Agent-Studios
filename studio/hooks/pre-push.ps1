[CmdletBinding()]
param(
    [string]$RemoteName,
    [string]$RemoteUrl
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Write-HookError {
    param([string]$Message)
    Write-Host "[pre-push] $Message" -ForegroundColor Red
}

function Write-HookWarn {
    param([string]$Message)
    Write-Host "[pre-push] $Message" -ForegroundColor Yellow
}

function Get-RepoRoot {
    $root = git rev-parse --show-toplevel 2>$null
    if (-not $root) {
        throw 'Not inside a git repository.'
    }
    return $root.Trim()
}

function Get-TestCommand {
    param([string]$RepoRoot)

    if ($env:GIT_HOOK_TEST_CMD) {
        return $env:GIT_HOOK_TEST_CMD
    }

    $configured = git config --get hooks.testCommand 2>$null
    if ($configured) {
        return $configured.Trim()
    }

    if (Test-Path (Join-Path $RepoRoot 'package.json')) { return 'npm test -- --runInBand' }
    if (Test-Path (Join-Path $RepoRoot 'pytest.ini') -or Test-Path (Join-Path $RepoRoot 'pyproject.toml')) { return 'pytest -q' }
    if (Get-ChildItem -Path $RepoRoot -Filter '*.sln' -File -ErrorAction SilentlyContinue | Select-Object -First 1) { return 'dotnet test --nologo' }
    if (Test-Path (Join-Path $RepoRoot 'go.mod')) { return 'go test ./...' }

    return $null
}

function Invoke-TestCommand {
    param(
        [string]$Command,
        [string]$RepoRoot
    )

    if (-not $Command) {
        Write-HookWarn 'No test command configured; skipping test run.'
        return $true
    }

    Write-Host "[pre-push] Running tests: $Command" -ForegroundColor Cyan
    Push-Location $RepoRoot
    try {
        & $env:ComSpec /c $Command
        if ($LASTEXITCODE -ne 0) {
            Write-HookError 'Tests failed.'
            return $false
        }
        return $true
    }
    finally {
        Pop-Location
    }
}

function Test-WipCommits {
    param([string[]]$PushLines)

    $wipPattern = '(?i)(^WIP\b|\bWIP\b|DO NOT MERGE|\[WIP\])'
    foreach ($line in $PushLines) {
        if (-not $line.Trim()) { continue }
        $parts = $line -split '\s+'
        if ($parts.Count -lt 4) { continue }

        $localSha = $parts[1]
        $remoteSha = $parts[3]
        $range = if ($remoteSha -match '^0+$') { $localSha } else { "$remoteSha..$localSha" }
        $commits = git log --format='%H%x09%s' $range 2>$null
        foreach ($commit in $commits) {
            $segments = $commit -split "`t", 2
            if ($segments.Count -eq 2 -and $segments[1] -match $wipPattern) {
                Write-HookError "WIP commit found in push range: $($segments[0]) $($segments[1])"
                return $false
            }
        }
    }

    return $true
}

function Warn-ProtectedBranchPush {
    param([string[]]$PushLines)

    $protectedRefs = @('refs/heads/main', 'refs/heads/master', 'refs/heads/production')
    foreach ($line in $PushLines) {
        if (-not $line.Trim()) { continue }
        $parts = $line -split '\s+'
        if ($parts.Count -lt 4) { continue }
        $localRef = $parts[0]
        $remoteRef = $parts[2]
        if ($protectedRefs -contains $localRef -or $protectedRefs -contains $remoteRef) {
            Write-HookWarn "You are pushing to a protected branch target ($remoteRef). Consider using a PR flow."
        }
    }
}

$repoRoot = Get-RepoRoot
$pushLines = @([Console]::In.ReadToEnd().Split([Environment]::NewLine, [System.StringSplitOptions]::RemoveEmptyEntries))

Warn-ProtectedBranchPush -PushLines $pushLines

if (-not (Test-WipCommits -PushLines $pushLines)) {
    exit 1
}

$testCommand = Get-TestCommand -RepoRoot $repoRoot
if (-not (Invoke-TestCommand -Command $testCommand -RepoRoot $repoRoot)) {
    exit 1
}

Write-Host '[pre-push] Validation passed.' -ForegroundColor Green
exit 0
