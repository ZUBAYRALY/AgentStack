[CmdletBinding()]
param([switch]$CheckOnly,[switch]$SkipZip)
$ErrorActionPreference='Stop'
$root=Split-Path -Parent $PSScriptRoot
$source=(Resolve-Path "$root/Universal/skills").Path
$common=[IO.File]::ReadAllText("$root/Universal/AgentStack-Rules.md").TrimEnd()
$targets=@(
    @{name='Claude'; skills="$root/Claude/.claude/skills"; rules="$root/Claude/.claude/CLAUDE.md"; adapter='claude'},
    @{name='Antigravity'; skills="$root/Antigravity/.gemini/config/skills"; rules="$root/Antigravity/.gemini/config/GEMINI.md"; adapter='antigravity'}
)
$files=@(Get-ChildItem -LiteralPath $source -Recurse -File -Force | Where-Object {$_.FullName -notmatch '[/\\](\.venv|__pycache__)[/\\]'})
if (@(Get-ChildItem -LiteralPath $source -Directory).Count -ne 24) {throw 'Expected 24 core skills.'}
foreach($f in $files | Where-Object Name -eq 'SKILL.md'){
    $t=[IO.File]::ReadAllText($f.FullName)
    if ($t -notmatch '(?s)^---\r?\n(.*?)\r?\n---') {throw "Missing metadata: $($f.FullName)"}
    $meta=$Matches[1]; $name=[regex]::Match($meta,'(?m)^name:\s*([a-z0-9-]+)\s*$').Groups[1].Value
    if ($name -ne $f.Directory.Name -or $meta -notmatch '(?m)^description:\s*\S') {throw "Invalid metadata: $($f.FullName)"}
    foreach($m in [regex]::Matches($t,'\]\((\.\.?/[^\s)]+)\)')){
        $p=($m.Groups[1].Value -split '#')[0]
        if (!(Test-Path -LiteralPath (Join-Path $f.Directory.FullName $p))) {throw "Broken reference: $($f.FullName) -> $p"}
    }
}
foreach($target in $targets){
    $rules=$common + "`n`n" + [IO.File]::ReadAllText("$PSScriptRoot/adapters/$($target.adapter).md").Trim() + "`n"
    if (!$CheckOnly) {[IO.File]::WriteAllText($target.rules,$rules,(New-Object System.Text.UTF8Encoding($false)))}
    if ([IO.File]::ReadAllText($target.rules) -ne $rules) {throw "Instruction drift: $($target.name)"}
    foreach($f in $files){
        $relative=$f.FullName.Substring($source.Length+1)
        $dst=Join-Path $target.skills $relative
        if (!$CheckOnly) { [IO.Directory]::CreateDirectory((Split-Path -Parent $dst)) | Out-Null; [IO.File]::Copy($f.FullName,$dst,$true) }
        if (!(Test-Path -LiteralPath $dst -PathType Leaf) -or (Get-FileHash -LiteralPath $f.FullName).Hash -ne (Get-FileHash -LiteralPath $dst).Hash) {throw "Skill drift: $($target.name)/$relative"}
    }
    $count=@(Get-ChildItem -LiteralPath $target.skills -Recurse -File -Force).Count
    if ($count -ne $files.Count) {throw "Unexpected extra files in $($target.skills); review manually."}
    Write-Host "Verified $($target.name): $count skill files."
}
if ($CheckOnly -or $SkipZip) {return}
Add-Type -AssemblyName System.IO.Compression.FileSystem
$staging=Join-Path $root ('assets/.build-' + [Guid]::NewGuid().ToString('N'))
[IO.Directory]::CreateDirectory($staging)|Out-Null
try {
    foreach($name in 'AgentStack','Claude','Antigravity'){
        $zipPath=Join-Path $staging "$name-Setup.zip"
        $zip=[IO.Compression.ZipFile]::Open($zipPath,[IO.Compression.ZipArchiveMode]::Create)
        try {
            function Add-ZipFile($file,$entry) {
                [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip,$file,$entry.Replace('\','/'),[IO.Compression.CompressionLevel]::Optimal)|Out-Null
            }
            foreach($f in $files){Add-ZipFile $f.FullName ('Universal/skills/' + $f.FullName.Substring($source.Length+1))}
            foreach($p in 'install.ps1','README.md','RELEASE_NOTES.md','Claude/.claude/CLAUDE.md','Antigravity/.gemini/config/GEMINI.md'){Add-ZipFile "$root/$p" $p}
            if($name -eq 'AgentStack'){Add-ZipFile "$root/setup-all.bat" 'setup-all.bat'}
            else{
                $bat=Join-Path $staging "$name.bat"
                $body="@echo off`r`npowershell.exe -NoProfile -ExecutionPolicy Bypass -File `"%~dp0install.ps1`" -Target $name %*`r`nset `"RC=%ERRORLEVEL%`"`r`npause`r`nexit /b %RC%`r`n"
                [IO.File]::WriteAllText($bat,$body,[Text.Encoding]::ASCII)
                Add-ZipFile $bat 'setup-all.bat'
            }
        } finally {$zip.Dispose()}
        $read=[IO.Compression.ZipFile]::OpenRead($zipPath)
        try {
            if($read.Entries.Count -ne ($files.Count+6)){throw "Archive entry count invalid: $name"}
            foreach($f in $files){
                $rel=('Universal/skills/'+$f.FullName.Substring($source.Length+1)).Replace('\','/')
                $entry=$read.GetEntry($rel);if(!$entry){throw "Missing archive skill: $rel"}
                $stream=$entry.Open();try{$hash=[BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($stream)).Replace('-','')}finally{$stream.Dispose()}
                if($hash -ne (Get-FileHash -LiteralPath $f.FullName).Hash){throw "Archive drift: $rel"}
            }
        } finally {$read.Dispose()}
        [IO.File]::Copy($zipPath,"$root/assets/$name-Setup.zip",$true)
        Write-Host "Built and verified $name-Setup.zip"
    }
} finally {
    # Only remove owned files in this uniquely named staging directory.
    Get-ChildItem -LiteralPath $staging -File | Remove-Item -Force
    Remove-Item -LiteralPath $staging
}
