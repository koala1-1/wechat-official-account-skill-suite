param(
  [string]$CodexHome = "$env:USERPROFILE\.codex"
)

$ErrorActionPreference = "Stop"

$source = Resolve-Path (Join-Path $PSScriptRoot "..\skills")
$target = Join-Path $CodexHome "skills"

New-Item -ItemType Directory -Force -Path $target | Out-Null

Get-ChildItem -LiteralPath $source -Directory | ForEach-Object {
  $destination = Join-Path $target $_.Name
  if (Test-Path -LiteralPath $destination) {
    $backup = "$destination.backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    Move-Item -LiteralPath $destination -Destination $backup
    Write-Host "Backed up existing skill: $backup"
  }
  Copy-Item -LiteralPath $_.FullName -Destination $destination -Recurse
  Write-Host "Installed skill: $destination"
}

Write-Host "Done. Restart Codex or reload skills if needed."

