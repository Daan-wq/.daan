# Sync .daan/ rules and workflows to .windsurf/
# Run from project root: .\.daan\adapters\windsurf\sync.ps1

$projectRoot = Split-Path -Parent (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))

# Ensure target directories exist
New-Item -ItemType Directory -Path "$projectRoot\.windsurf\rules" -Force | Out-Null
New-Item -ItemType Directory -Path "$projectRoot\.windsurf\workflows" -Force | Out-Null

# Sync rules
$rulesCount = 0
Get-ChildItem "$projectRoot\.daan\rules\*.md" | ForEach-Object {
    Copy-Item $_.FullName "$projectRoot\.windsurf\rules\$($_.Name)" -Force
    $rulesCount++
}

# Sync workflows
$workflowsCount = 0
Get-ChildItem "$projectRoot\.daan\workflows\*.md" | Where-Object { $_.Length -gt 0 } | ForEach-Object {
    Copy-Item $_.FullName "$projectRoot\.windsurf\workflows\$($_.Name)" -Force
    $workflowsCount++
}

Write-Host "Synced $rulesCount rules and $workflowsCount workflows to .windsurf/"
