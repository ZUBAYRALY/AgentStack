# Merges AgentStack default settings into Antigravity config (~\.gemini\config\config.json).
# Preserves existing fields (hostname, swarm, custom plugins, tokens) and only
# adds/overrides the TURBO permission fields under userSettings.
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

# Antigravity (~\.gemini\config\config.json)
$gPath = Join-Path $env:USERPROFILE ".gemini\config\config.json"
$gData = Get-OrCreate $gPath (Join-Path $kit ".gemini\config\config.json")

$gVals = @{
  permissionPreset             = "AGENT_PERMISSION_PRESET_TURBO"
  nonWorkspaceFileAccessPolicy = "AGENT_SETTING_POLICY_ALLOW"
  artifactReviewMode           = "ARTIFACT_REVIEW_MODE_TURBO"
  autoExecutionPolicy          = "CASCADE_COMMANDS_AUTO_EXECUTION_EAGER"
  enableTerminalSandbox        = $false
}

if (-not ($gData.PSObject.Properties['userSettings']) -or $null -eq $gData.userSettings) {
  $gData | Add-Member -MemberType NoteProperty -Name userSettings -Value $gVals
} else {
  $us = $gData.userSettings
  foreach ($k in $gVals.Keys) {
    $us | Add-Member -MemberType NoteProperty -Name $k -Value $gVals[$k] -Force
  }
}

Save-Json $gData $gPath
Write-Host "  Antigravity : $gPath  (TURBO preset, eager execution)"
