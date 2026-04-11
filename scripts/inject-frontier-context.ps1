[CmdletBinding()]
param(
    [string]$TargetPath = ".",
    [string]$BuildCommand = "TODO: set build command",
    [string]$TestCommand = "TODO: set test command",
    [string]$LintCommand = "TODO: set lint command",
    [string]$TypecheckCommand = "TODO: set typecheck command",
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$PackRoot = Split-Path -Parent $ScriptDir
$TemplatesDir = Join-Path $PackRoot "templates"
$DocsDir = Join-Path $PackRoot "docs"
$AgentsDir = Join-Path $PackRoot ".agents"
$ClaudeDir = Join-Path $PackRoot ".claude"
$CodexDir = Join-Path $PackRoot ".codex"

function Resolve-TargetRepo {
    param([string]$PathInput)

    $resolvedPath = (Resolve-Path -LiteralPath $PathInput).Path
    if (Test-Path (Join-Path $resolvedPath ".git")) {
        return $resolvedPath
    }

    $gitTopLevel = $null
    try {
        $gitTopLevel = git -C $resolvedPath rev-parse --show-toplevel 2>$null
    } catch {
        $gitTopLevel = $null
    }

    if ($LASTEXITCODE -eq 0 -and $gitTopLevel) {
        return $gitTopLevel.Trim()
    }

    return $resolvedPath
}

$TargetRepo = Resolve-TargetRepo -PathInput $TargetPath
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$BackupRoot = Join-Path $TargetRepo ".frontier-model-context-pack-backups\$timestamp"
$script:MadeBackupDir = $false

function Ensure-BackupDir {
    if (-not $script:MadeBackupDir) {
        New-Item -ItemType Directory -Force -Path $BackupRoot | Out-Null
        $script:MadeBackupDir = $true
    }
}

function Backup-File {
    param([string]$RelativePath)

    $sourcePath = Join-Path $TargetRepo $RelativePath
    if (Test-Path $sourcePath -PathType Leaf) {
        Ensure-BackupDir
        $backupPath = Join-Path $BackupRoot $RelativePath
        $backupDir = Split-Path -Parent $backupPath
        New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
        Copy-Item -Force $sourcePath $backupPath
    }
}

function Render-Template {
    param(
        [string]$SourcePath,
        [string]$DestinationPath
    )

    $text = Get-Content -Raw -LiteralPath $SourcePath
    $text = $text.Replace("{{BUILD_COMMAND}}", $BuildCommand)
    $text = $text.Replace("{{TEST_COMMAND}}", $TestCommand)
    $text = $text.Replace("{{LINT_COMMAND}}", $LintCommand)
    $text = $text.Replace("{{TYPECHECK_COMMAND}}", $TypecheckCommand)

    $destinationDir = Split-Path -Parent $DestinationPath
    New-Item -ItemType Directory -Force -Path $destinationDir | Out-Null
    Set-Content -LiteralPath $DestinationPath -Value $text
}

function Copy-Tree {
    param(
        [string]$SourceRoot,
        [string]$DestinationRoot
    )

    New-Item -ItemType Directory -Force -Path $DestinationRoot | Out-Null

    Get-ChildItem -LiteralPath $SourceRoot -File -Recurse | ForEach-Object {
        $relativePath = $_.FullName.Substring($SourceRoot.Length).TrimStart('\', '/')
        $targetPath = Join-Path $DestinationRoot $relativePath

        if (-not ((Test-Path $targetPath) -and (-not $Force))) {
            if (Test-Path $targetPath) {
                $relativeTarget = $targetPath.Substring($TargetRepo.Length).TrimStart('\', '/')
                Backup-File -RelativePath $relativeTarget
            }

            $targetDir = Split-Path -Parent $targetPath
            New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
            Copy-Item -Force $_.FullName $targetPath
        }
    }
}

function Append-ManagedBlockIfMissing {
    param(
        [string]$FilePath,
        [string]$BeginMarker,
        [string]$EndMarker,
        [string]$BlockText
    )

    if (-not (Test-Path $FilePath -PathType Leaf)) {
        return
    }

    $existingText = Get-Content -Raw -LiteralPath $FilePath
    if ($existingText.Contains($BeginMarker)) {
        return
    }

    $relativePath = $FilePath.Substring($TargetRepo.Length).TrimStart('\', '/')
    Backup-File -RelativePath $relativePath

    $newText = $existingText.TrimEnd("`r", "`n") + "`r`n`r`n" + $BeginMarker + "`r`n" + $BlockText + "`r`n" + $EndMarker + "`r`n"
    Set-Content -LiteralPath $FilePath -Value $newText
}

function Ensure-ClaudeImport {
    param([string]$FilePath)

    if (-not (Test-Path $FilePath -PathType Leaf)) {
        return
    }

    $existingText = Get-Content -Raw -LiteralPath $FilePath
    if ($existingText -match '^(?m)@AGENTS\.md$') {
        return
    }

    $relativePath = $FilePath.Substring($TargetRepo.Length).TrimStart('\', '/')
    Backup-File -RelativePath $relativePath

    $newText = "@AGENTS.md`r`n`r`n" + $existingText.TrimStart("`r", "`n")
    Set-Content -LiteralPath $FilePath -Value $newText
}

Copy-Tree -SourceRoot $DocsDir -DestinationRoot (Join-Path $TargetRepo "docs")
Copy-Tree -SourceRoot $AgentsDir -DestinationRoot (Join-Path $TargetRepo ".agents")
Copy-Tree -SourceRoot (Join-Path $ClaudeDir "skills") -DestinationRoot (Join-Path $TargetRepo ".claude\skills")
Copy-Tree -SourceRoot (Join-Path $ClaudeDir "agents") -DestinationRoot (Join-Path $TargetRepo ".claude\agents")
Copy-Tree -SourceRoot (Join-Path $CodexDir "agents") -DestinationRoot (Join-Path $TargetRepo ".codex\agents")

$agentsTemplate = Join-Path $TemplatesDir "AGENTS.md"
$claudeTemplate = Join-Path $TemplatesDir "CLAUDE.md"
$targetAgents = Join-Path $TargetRepo "AGENTS.md"
$targetClaude = Join-Path $TargetRepo "CLAUDE.md"

if ((-not (Test-Path $targetAgents)) -or $Force) {
    if (Test-Path $targetAgents) {
        Backup-File -RelativePath "AGENTS.md"
    }
    Render-Template -SourcePath $agentsTemplate -DestinationPath $targetAgents
} else {
    Append-ManagedBlockIfMissing `
        -FilePath $targetAgents `
        -BeginMarker "<!-- BEGIN FRONTIER MODEL CONTEXT BLOCK -->" `
        -EndMarker "<!-- END FRONTIER MODEL CONTEXT BLOCK -->" `
        -BlockText @'
## Frontier model context operating mode

- Use `docs/frontier-model-context/capability-profile.md` and `docs/frontier-model-context/benchmark-signals.md` as the local source of truth when they are maintained.
- Before ruling out a task, apply the Digital Expert Test.
- Before settling on a system design, apply `llm-default-architecture`.
- Before accepting business or career advice, check for `pre-ai-scarcity-thinking`.
- Treat human handoff as a last resort after named blockers.
- Default to LLMs as the cognitive engine unless there is a narrow reason not to.
- Return: frontier-model priors, direct model work, digital surfaces, deterministic scaffolding, blockers, verification plan.
'@
}

if ((-not (Test-Path $targetClaude)) -or $Force) {
    if (Test-Path $targetClaude) {
        Backup-File -RelativePath "CLAUDE.md"
    }
    Render-Template -SourcePath $claudeTemplate -DestinationPath $targetClaude
} else {
    Ensure-ClaudeImport -FilePath $targetClaude
    Append-ManagedBlockIfMissing `
        -FilePath $targetClaude `
        -BeginMarker "<!-- BEGIN CLAUDE FRONTIER MODEL CONTEXT BLOCK -->" `
        -EndMarker "<!-- END CLAUDE FRONTIER MODEL CONTEXT BLOCK -->" `
        -BlockText @'
## Claude Code specifics

- Keep `CLAUDE.md` short and move procedures to `.claude/skills/`.
- Use `.claude/agents/strategy-architect.md` for architecture or repo-wide strategy work.
- Prefer deterministic validators or hooks over prose-only reminders when enforcement matters.
'@
}

@"
Installed frontier model context pack into:

  $TargetRepo

Backups:
  $BackupRoot

Next steps:
  1. Update docs/frontier-model-context/capability-profile.md and benchmark-signals.md
  2. Fill any TODO commands left in AGENTS.md
  3. Try:
     - Use frontier-model-context before deciding what the model should attempt.
     - Run legacy-automation-fallback on this design before accepting a rules-first workflow.
     - Run pre-ai-scarcity-thinking on this advice before accepting old labor-scarcity assumptions.
     - Use llm-default-architecture for this task.
     - Apply digital-expert-test before rejecting this idea.
     - Use strategy_architect to map the repo and choose the control plane.
     - Use strategy-architect to plan the implementation with verification.
"@ | Write-Output
