[CmdletBinding()]
param(
    [ValidateSet('Claude','Antigravity','Both')][string]$Target,
    [string]$HomePath = $env:USERPROFILE
)
$ErrorActionPreference = 'Stop'
if (-not $Target) {
    Write-Host 'AgentStack 3.1 Setup'
    Write-Host '1. Claude Code'
    Write-Host '2. Antigravity'
    Write-Host '3. Both'
    Write-Host '0. Cancel'
    do {
        $choice = Read-Host 'Select installation target'
        if ($choice -eq '0') { return }
    } until ($choice -in '1','2','3')
    $Target = @{'1'='Claude';'2'='Antigravity';'3'='Both'}[$choice]
}
if (-not $HomePath) { throw 'HomePath is unavailable.' }
$homeRoot = [IO.Path]::GetFullPath($HomePath)
if (-not (Test-Path -LiteralPath $homeRoot -PathType Container)) { throw "Home directory does not exist: $homeRoot" }
$source = Join-Path $PSScriptRoot 'Universal/skills'
$targets = if ($Target -eq 'Both') { @('Claude','Antigravity') } else { @($Target) }
$stamp = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,8)
$backup = Join-Path $homeRoot ".agentstack/backups/$stamp"
$checkedDirectories = @{}
$records = New-Object 'System.Collections.Generic.List[object]'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$start = '<!-- AGENTSTACK:BEGIN -->'
$end = '<!-- AGENTSTACK:END -->'

function Assert-SafePath([string]$path) {
    $full = [IO.Path]::GetFullPath($path)
    $prefix = $homeRoot.TrimEnd('\','/') + [IO.Path]::DirectorySeparatorChar
    if (-not $full.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw "Path outside home: $full" }
    for ($p = $full; $p -ne $homeRoot -and $p; $p = [IO.Path]::GetDirectoryName($p)) {
        if ($p -ne $full -and $checkedDirectories.ContainsKey($p)) { break }
        if (Test-Path -LiteralPath $p) {
            if ((Get-Item -LiteralPath $p -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
                throw "Refusing linked destination: $p"
            }
            if ([IO.Directory]::Exists($p)) { $checkedDirectories[$p] = $true }
        }
    }
    return $full
}
function Write-ManagedFile([string]$relative, [byte[]]$bytes) {
    $dst = Assert-SafePath (Join-Path $homeRoot $relative)
    $exists = Test-Path -LiteralPath $dst -PathType Leaf
    if ($exists -and [Convert]::ToBase64String([IO.File]::ReadAllBytes($dst)) -eq [Convert]::ToBase64String($bytes)) { return }
    if ((Test-Path -LiteralPath $dst) -and -not $exists) { throw "Not a file: $dst" }
    if ($exists) {
        $bak = Assert-SafePath (Join-Path $backup $relative)
        [IO.Directory]::CreateDirectory((Split-Path -Parent $bak)) | Out-Null
        [IO.File]::Copy($dst,$bak,$false)
    }
    $records.Add([pscustomobject]@{relative=$relative; existed=$exists})
    [IO.Directory]::CreateDirectory((Split-Path -Parent $dst)) | Out-Null
    [IO.File]::WriteAllBytes($dst,$bytes)
    if ([Convert]::ToBase64String([IO.File]::ReadAllBytes($dst)) -ne [Convert]::ToBase64String($bytes)) { throw "Verification failed: $dst" }
}
function Write-Manifest {
    $manifest = Assert-SafePath (Join-Path $backup 'manifest.json')
    [IO.Directory]::CreateDirectory((Split-Path -Parent $manifest)) | Out-Null
    $json = ConvertTo-Json -InputObject @($records.ToArray()) -Depth 5
    [IO.File]::WriteAllText($manifest,$json,$utf8)
}
function Install-Tree([string]$src,[string]$relative) {
    foreach ($f in Get-ChildItem -LiteralPath $src -Recurse -File -Force) {
        $rel = $f.FullName.Substring($src.Length+1)
        Write-ManagedFile (Join-Path $relative $rel) ([IO.File]::ReadAllBytes($f.FullName))
    }
}
function Install-Rules([string]$src,[string]$relative) {
    $dst = Assert-SafePath (Join-Path $homeRoot $relative)
    $body = [IO.File]::ReadAllText($src).Trim()
    $block = "$start`r`n$body`r`n$end"
    $old = if (Test-Path -LiteralPath $dst -PathType Leaf) { [IO.File]::ReadAllText($dst) } else { '' }
    $pattern = '(?s)' + [regex]::Escape($start) + '.*?' + [regex]::Escape($end)
    if ($old.Contains($start) -xor $old.Contains($end)) { throw "Unmatched AgentStack markers in $dst" }
    if ([regex]::Matches($old,$pattern).Count -gt 1) { throw "Duplicate AgentStack blocks in $dst" }
    if ($old -match $pattern) {
        $merged = [regex]::Replace($old,$pattern,[System.Text.RegularExpressions.MatchEvaluator]{param($m) $block})
    } elseif ($old -match '(?s)^# Personal Instructions\s+## 1\. Mandatory Auto-Skill Routing.*?## 5\. Shared State.*?\s*$' -and $old -match 'AgentStack skills live globally') {
        # Match only an unmodified v3.0 instruction file, independent of line endings.
        $legacyHashes = @{'CLAUDE.md'='25C9502CA46FA1121D54280F2493D56B63FFE2734F4093BCE224288AAD435E3B';'GEMINI.md'='F760E7021E0E84A9E75ACD25B99307739E8A4F7CEBFB35012D828EAECABD0F47'}
        $normalized = $old.Trim().Replace("`r`n","`n")
        $sha = [Security.Cryptography.SHA256]::Create()
        try { $fingerprint = [BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($normalized))).Replace('-','') }
        finally { $sha.Dispose() }
        if ($fingerprint -eq $legacyHashes[[IO.Path]::GetFileName($relative)]) { $merged = "$block`r`n" }
        else { throw "Legacy AgentStack instructions contain custom edits: $dst. Back up and remove the old AgentStack section before retrying." }
    } else {
        $merged = if ($old) { $old.TrimEnd() + "`r`n`r`n" + $block + "`r`n" } else { "$block`r`n" }
    }
    Write-ManagedFile $relative ($utf8.GetBytes($merged))
}
try {
    if (-not (Test-Path -LiteralPath $source -PathType Container)) { throw 'Universal skills are missing.' }
    $source = (Resolve-Path -LiteralPath $source).Path
    $skills = @(Get-ChildItem -LiteralPath $source -Directory)
    if ($skills.Count -ne 24) { throw 'Expected 24 core skills.' }
    foreach ($s in $skills) { if (-not (Test-Path -LiteralPath (Join-Path $s.FullName 'SKILL.md'))) { throw "Missing skill: $($s.Name)" } }
    foreach ($name in $targets) {
        Write-Host "Installing $name..."
        if ($name -eq 'Claude') {
            $base = '.claude'
            $instruction = 'CLAUDE.md'
            $rule = Join-Path $PSScriptRoot 'Claude/.claude/CLAUDE.md'
        } else {
            $base = '.gemini/config'
            $instruction = 'GEMINI.md'
            $rule = Join-Path $PSScriptRoot 'Antigravity/.gemini/config/GEMINI.md'
        }
        Install-Tree $source (Join-Path $base 'skills')
        Install-Rules $rule (Join-Path $base $instruction)
        if ($name -eq 'Claude') {
            Install-Tree (Join-Path $source 'seo/agents') (Join-Path $base 'agents/agentstack-seo')
        }
        Write-Host "  Verified 24 skills and instructions for $name."
    }
    if ($records.Count) { Write-Manifest; Write-Host "Backup and rollback manifest: $backup" }
    else { Write-Host 'Already up to date; no files changed.' }
    Write-Host 'Existing permission settings were not modified. Review any previous bypass/TURBO settings in your agent.'
    Write-Host 'Setup complete. Restart the selected agent(s).'
} catch {
    $failure = $_
    Write-Warning "Installation failed: $failure"
    $rollbackFailed = $false
    for ($i=$records.Count-1; $i -ge 0; $i--) {
        $entry=$records[$i]
        try {
            $dst=Assert-SafePath (Join-Path $homeRoot $entry.relative)
            if ($entry.existed) { [IO.File]::Copy((Join-Path $backup $entry.relative),$dst,$true) }
            elseif (Test-Path -LiteralPath $dst -PathType Leaf) { Remove-Item -LiteralPath $dst -Force }
        } catch { $rollbackFailed=$true; Write-Warning "Rollback failed for $($entry.relative): $_" }
    }
    if ($records.Count) { Write-Manifest }
    if ($rollbackFailed) { throw "Installation failed; manual recovery may be necessary: $backup" }
    throw "Installation failed and file changes were rolled back: $failure"
}
