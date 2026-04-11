$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$PackRoot = Split-Path -Parent $ScriptDir

$agentsSkillsDir = Join-Path $PackRoot ".agents\skills"
$claudeSkillsDir = Join-Path $PackRoot ".claude\skills"
$claudeAgentsDir = Join-Path $PackRoot ".claude\agents"
$codexAgentsDir = Join-Path $PackRoot ".codex\agents"

foreach ($path in @($agentsSkillsDir, $claudeSkillsDir, $claudeAgentsDir, $codexAgentsDir)) {
    if (Test-Path $path) {
        Remove-Item -Recurse -Force $path
    }
    New-Item -ItemType Directory -Force -Path $path | Out-Null
}

$skillsRoot = Join-Path $PackRoot "skills"
Get-ChildItem -Path $skillsRoot -Directory | ForEach-Object {
    $skillName = $_.Name
    $sourceDir = $_.FullName
    $agentsTarget = Join-Path $agentsSkillsDir $skillName
    $claudeTarget = Join-Path $claudeSkillsDir $skillName

    New-Item -ItemType Directory -Force -Path $agentsTarget | Out-Null
    New-Item -ItemType Directory -Force -Path $claudeTarget | Out-Null

    Get-ChildItem -LiteralPath $sourceDir -File | ForEach-Object {
        Copy-Item -Force $_.FullName $agentsTarget
    }

    Get-ChildItem -LiteralPath $sourceDir -Directory | ForEach-Object {
        Copy-Item -Recurse -Force $_.FullName $agentsTarget
    }

    Copy-Item -Force (Join-Path $sourceDir "SKILL.md") (Join-Path $claudeTarget "SKILL.md")

    $referencePath = Join-Path $sourceDir "reference.md"
    if (Test-Path $referencePath) {
        Copy-Item -Force $referencePath (Join-Path $claudeTarget "reference.md")
    }
}

Copy-Item -Recurse -Force (Join-Path $PackRoot "agents\claude\*") $claudeAgentsDir
Copy-Item -Recurse -Force (Join-Path $PackRoot "agents\codex\*") $codexAgentsDir

Write-Output "Packaged mirrors rebuilt."
