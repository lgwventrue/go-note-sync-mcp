# Sync mcp-skill development files into publish-skill/note-sync
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $Root
$Src = Join-Path $RepoRoot "mcp-skill"
$Dst = Join-Path $Root "note-sync"

if (-not (Test-Path (Join-Path $Src "SKILL.md"))) {
    Write-Error "Source not found: $Src"
}

Write-Host "Syncing $Src -> $Dst (references only, SKILL.md preserved)"

# Sync references
$RefSrc = Join-Path $Src "references"
$RefDst = Join-Path $Dst "references"
if (Test-Path $RefSrc) {
    New-Item -ItemType Directory -Force -Path $RefDst | Out-Null
    Copy-Item -Path (Join-Path $RefSrc "*") -Destination $RefDst -Recurse -Force
}

Write-Host "Synced references. Review note-sync/SKILL.md and manifest.json before publish."
