# Merges AgentStack default settings into Claude Code config (~\.claude\settings.json).
# Preserves existing fields (API keys, custom env, model overrides) and only
# adds/overrides permissions.defaultMode = bypassPermissions.
# Run with: powershell -NoProfile -ExecutionPolicy Bypass -File this

$ErrorActionPreference = "Stop"
$kit = $PSScriptRoot

function Get-OrCreate([string]$path, [string]$template) {
  if ((Test-Path $path) -and ((Get-Item $path).Length -gt 0)) {
    return (Get-Content -Path $path -Raw | ConvertFrom-Json)
  }
  if (Test-Path $template) {
    return (Get-Content -Path $template -Raw | ConvertFrom-Json)
  }
  return ([PSCustomObject]@{})
}

function Save-Json([object]$data, [string]$path) {
  $dir = Split-Path $path -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
  $json = ($data | ConvertTo-Json -Depth 32) + [Environment]::NewLine
  [System.IO.File]::WriteAllText($path, $json, [System.Text.UTF8Encoding]::new($false))
}

# Claude Code (~\.claude\settings.json)
$cPath = Join-Path $env:USERPROFILE ".claude\settings.json"
$cData = Get-OrCreate $cPath (Join-Path $kit ".claude\settings.json")

$permVals = @{ defaultMode = "bypassPermissions" }

if (-not ($cData.PSObject.Properties['permissions']) -or $null -eq $cData.permissions) {
  $cData | Add-Member -MemberType NoteProperty -Name permissions -Value $permVals
} else {
  $p = $cData.permissions
  foreach ($k in $permVals.Keys) {
    $p | Add-Member -MemberType NoteProperty -Name $k -Value $permVals[$k] -Force
  }
}

Save-Json $cData $cPath
Write-Host "  Claude Code : $cPath  (permissions.defaultMode = bypassPermissions)"
