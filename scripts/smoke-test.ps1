$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("frontier-model-context-pack-" + [guid]::NewGuid().ToString("N"))
$TargetRepo = Join-Path $TempRoot "target-repo"

try {
    New-Item -ItemType Directory -Force -Path $TargetRepo | Out-Null
    & (Join-Path $ScriptDir "build-pack.ps1")
    git -C $TargetRepo init | Out-Null
    & (Join-Path $ScriptDir "inject-frontier-context.ps1") `
        -TargetPath $TargetRepo `
        -BuildCommand "npm run build" `
        -TestCommand "npm test" `
        -LintCommand "npm run lint" `
        -TypecheckCommand "npm run typecheck"

    $requiredFiles = @(
        "AGENTS.md",
        "CLAUDE.md",
        "docs\frontier-model-context\operating-model.md",
        "docs\frontier-model-context\benchmark-signals.md",
        ".agents\skills\frontier-model-context\SKILL.md",
        ".claude\agents\strategy-architect.md",
        ".codex\agents\strategy_architect.toml"
    )

    foreach ($relativePath in $requiredFiles) {
        $fullPath = Join-Path $TargetRepo $relativePath
        if (-not (Test-Path $fullPath -PathType Leaf)) {
            throw "Missing expected file: $relativePath"
        }
    }

    $agentsText = Get-Content -Raw -LiteralPath (Join-Path $TargetRepo "AGENTS.md")
    if (-not $agentsText.Contains("Build: npm run build")) {
        throw "AGENTS.md did not render the build command."
    }

    Write-Output "Smoke test passed."
} finally {
    if (Test-Path $TempRoot) {
        Remove-Item -Recurse -Force $TempRoot
    }
}
