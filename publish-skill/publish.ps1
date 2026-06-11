# Publish note-sync skill to ClawHub (Windows)
param(
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$ManifestPath = Join-Path $Root "manifest.json"
$Manifest = Get-Content $ManifestPath -Raw | ConvertFrom-Json

$SkillPath = Join-Path $Root $Manifest.skillDir
if (-not (Test-Path (Join-Path $SkillPath "SKILL.md"))) {
    Write-Error "SKILL.md not found in $SkillPath"
}

$Args = @(
    "skill", "publish", $SkillPath,
    "--slug", $Manifest.slug,
    "--name", $Manifest.name,
    "--version", $Manifest.version,
    "--changelog", $Manifest.changelog
)

if ($DryRun) {
    $Args += "--dry-run"
}

Write-Host "Running: clawhub $($Args -join ' ')"
& clawhub @Args
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Done. Slug: $($Manifest.slug) v$($Manifest.version)"
