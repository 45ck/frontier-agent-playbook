param(
    [string]$OutputPath = "context-anywhere.md"
)

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

if ([System.IO.Path]::IsPathRooted($OutputPath)) {
    $resolvedOutputPath = [System.IO.Path]::GetFullPath($OutputPath)
} else {
    $resolvedOutputPath = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $OutputPath))
}

function Get-RepoSourcePaths {
    param(
        [string]$RootPath,
        [string]$ExcludedOutputPath
    )

    $normalizedRootPath = [System.IO.Path]::GetFullPath($RootPath).TrimEnd('\')
    $rootPrefix = $normalizedRootPath + '\'
    $gitDirectory = [System.IO.Path]::GetFullPath((Join-Path $RootPath ".git"))
    $gitPrefix = $gitDirectory + [System.IO.Path]::DirectorySeparatorChar

    $files = Get-ChildItem -LiteralPath $RootPath -Recurse -Force -File | Where-Object {
        $fullPath = [System.IO.Path]::GetFullPath($_.FullName)
        $fullPath -ne $ExcludedOutputPath -and -not $fullPath.StartsWith($gitPrefix, [System.StringComparison]::OrdinalIgnoreCase)
    } | ForEach-Object {
        $fullPath = [System.IO.Path]::GetFullPath($_.FullName)
        $fullPath.Substring($rootPrefix.Length).Replace('\', '/')
    } | Sort-Object

    return [string[]]$files
}

function Shift-MarkdownHeadings {
    param(
        [string]$Content,
        [int]$Levels = 2
    )

    $lines = $Content -split "`r?`n", 0
    $inFrontMatter = $lines.Count -gt 0 -and $lines[0] -eq "---"
    $inFence = $false

    for ($index = 0; $index -lt $lines.Count; $index++) {
        $line = $lines[$index]

        if ($inFrontMatter) {
            if ($index -gt 0 -and $line -eq "---") {
                $inFrontMatter = $false
            }
            continue
        }

        if ($line -match '^\s*(```|~~~)') {
            $inFence = -not $inFence
            continue
        }

        if (-not $inFence -and $line -match '^(#{1,6})(\s+.*)$') {
            $newLevel = [Math]::Min(6, $matches[1].Length + $Levels)
            $lines[$index] = ("#" * $newLevel) + $matches[2]
        }
    }

    return ($lines -join "`n").Trim()
}

function Wrap-InFence {
    param(
        [string]$Content,
        [string]$Language = ""
    )

    $trimmed = $Content.Trim()

    if ([string]::IsNullOrWhiteSpace($Language)) {
        return '```' + "`n" + $trimmed + "`n" + '```'
    }

    return '```' + $Language + "`n" + $trimmed + "`n" + '```'
}

function Format-RepoFileContent {
    param(
        [string]$Path,
        [string]$Content
    )

    $fileName = [System.IO.Path]::GetFileName($Path)
    $extension = [System.IO.Path]::GetExtension($Path).ToLowerInvariant()

    switch ($extension) {
        ".md" { return Shift-MarkdownHeadings -Content $Content -Levels 2 }
        ".txt" { return Shift-MarkdownHeadings -Content $Content -Levels 2 }
        ".ps1" { return Wrap-InFence -Content $Content -Language "powershell" }
        ".yaml" { return Wrap-InFence -Content $Content -Language "yaml" }
        ".yml" { return Wrap-InFence -Content $Content -Language "yaml" }
        default {
            if ($fileName -eq ".gitignore") {
                return Wrap-InFence -Content $Content -Language "gitignore"
            }

            if ($fileName -eq "LICENSE") {
                return Wrap-InFence -Content $Content -Language "text"
            }

            return $Content.Trim()
        }
    }
}

$sourcePaths = Get-RepoSourcePaths -RootPath $repoRoot -ExcludedOutputPath $resolvedOutputPath
$bundle = New-Object System.Collections.Generic.List[string]

$bundle.Add("# Context Anywhere")
$bundle.Add("")
$bundle.Add('Single-file context bundle for `frontier-agent-playbook`.')
$bundle.Add("")
$bundle.Add("Use this when an agent needs the repo's full operating doctrine, playbook, and repository context in one Markdown artifact.")
$bundle.Add("")
$bundle.Add('This bundle includes every repository file except `.git/` metadata and `context-anywhere.md` itself.')
$bundle.Add("")
$bundle.Add("Regenerate with:")
$bundle.Add("")
$bundle.Add('```powershell')
$bundle.Add("powershell -File scripts/build-context-anywhere.ps1")
$bundle.Add('```')
$bundle.Add("")
$bundle.Add("## Included Sources (" + $sourcePaths.Count + " files)")
$bundle.Add("")

foreach ($sourcePath in $sourcePaths) {
    $bundle.Add('- `' + $sourcePath + '`')
}

foreach ($sourcePath in $sourcePaths) {
    $fullPath = Join-Path $repoRoot $sourcePath

    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "Missing source file: $sourcePath"
    }

    $content = Get-Content -LiteralPath $fullPath -Raw
    $formattedContent = Format-RepoFileContent -Path $sourcePath -Content $content

    $bundle.Add("")
    $bundle.Add("## $sourcePath")
    $bundle.Add("")
    $bundle.Add('_Canonical source: `' + $sourcePath + '`_')
    $bundle.Add("")
    $bundle.Add($formattedContent)
}

$bundleText = ($bundle -join "`n").TrimEnd() + "`n"
Set-Content -LiteralPath $resolvedOutputPath -Value $bundleText -Encoding utf8
