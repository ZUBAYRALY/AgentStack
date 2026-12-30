$ErrorActionPreference='Stop'
$repo=Split-Path -Parent $PSScriptRoot
$run=Join-Path $PSScriptRoot ('.run-' + [Guid]::NewGuid().ToString('N'))
function Check($condition,$message){if(!$condition){throw $message}}
function New-TestHome($name){$p=Join-Path $run $name; [IO.Directory]::CreateDirectory($p)|Out-Null; return $p}
try {
    $c=New-TestHome 'claude'
    [IO.Directory]::CreateDirectory("$c/.claude")|Out-Null
    $settings='{"permissions":{"defaultMode":"acceptEdits"},"custom":true}'
    $personal='# Existing personal instructions'
    [IO.File]::WriteAllText("$c/.claude/settings.json",$settings)
    [IO.File]::WriteAllText("$c/.claude/CLAUDE.md",$personal)
    & "$repo/install.ps1" -Target Claude -HomePath $c
    Check (Test-Path "$c/.claude/skills/rules/SKILL.md") 'Claude skills missing'
    Check (!(Test-Path "$c/.gemini")) 'Claude-only touched Antigravity'
    Check ((Get-Content "$c/.claude/settings.json" -Raw) -eq $settings) 'Settings changed'
    Check ((Get-Content "$c/.claude/CLAUDE.md" -Raw).Contains($personal)) 'Personal rules lost'
    Check (@(Get-ChildItem "$c/.claude/agents/agentstack-seo" -File).Count -eq 18) 'Missing SEO agents'
    $before=(Get-FileHash "$c/.claude/CLAUDE.md").Hash
    & "$repo/install.ps1" -Target Claude -HomePath $c
    Check ((Get-FileHash "$c/.claude/CLAUDE.md").Hash -eq $before) 'Repeated install changed rules'
    $a=New-TestHome 'antigravity'
    [IO.Directory]::CreateDirectory("$a/.gemini/config")|Out-Null
    [IO.File]::WriteAllText("$a/.gemini/config/config.json",'{"custom":123}')
    & "$repo/install.ps1" -Target Antigravity -HomePath $a
    Check (Test-Path "$a/.gemini/config/skills/rules/SKILL.md") 'Antigravity skills missing'
    Check (!(Test-Path "$a/.claude")) 'Antigravity-only touched Claude'
    Check ((Get-Content "$a/.gemini/config/config.json" -Raw) -eq '{"custom":123}') 'Antigravity config changed'
    & "$repo/install.ps1" -Target Both -HomePath $a
    Check (Test-Path "$a/.claude/skills/rules/SKILL.md") 'Both did not install Claude'
    Check (@(Get-ChildItem "$a/.claude/skills" -Directory).Count -eq 24) 'Incorrect Claude count'
    Check (@(Get-ChildItem "$a/.gemini/config/skills" -Directory).Count -eq 24) 'Incorrect Antigravity count'
    $f=New-TestHome 'failure'
    [IO.Directory]::CreateDirectory("$f/.claude")|Out-Null
    [IO.File]::WriteAllText("$f/.claude/CLAUDE.md",'<!-- AGENTSTACK:BEGIN -->')
    $failed=$false
    try { & "$repo/install.ps1" -Target Claude -HomePath $f } catch {$failed=$true}
    Check $failed 'Expected malformed-rule failure'
    Check (!(Test-Path "$f/.claude/skills/rules/SKILL.md")) 'Rollback left installed files'
    Check ((Get-Content "$f/.claude/CLAUDE.md" -Raw) -eq '<!-- AGENTSTACK:BEGIN -->') 'Rollback changed original instructions'
    Write-Host 'PASS: Claude, Antigravity, Both, settings preservation, idempotency, SEO agents, failure rollback.'
} finally {
    $absolute=[IO.Path]::GetFullPath($run)
    $base=[IO.Path]::GetFullPath($PSScriptRoot)+[IO.Path]::DirectorySeparatorChar
    if ($absolute.StartsWith($base,[StringComparison]::OrdinalIgnoreCase) -and (Split-Path $absolute -Leaf) -like '.run-*' -and (Test-Path -LiteralPath $absolute)) {Remove-Item -LiteralPath $absolute -Recurse -Force}
}
