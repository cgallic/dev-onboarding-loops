param(
    [string]$Root = (Get-Location).Path,
    [string]$OutDir = ".onboarding-runs",
    [string[]]$IncludeExtensions = @(".md"),
    [string[]]$IgnoredDirectories = @(".git", ".onboarding-runs", "node_modules", ".next", "dist", "build", "coverage", "vendor")
)

$ErrorActionPreference = "Stop"

function Normalize-PathText {
    param([string]$Path)
    return (($Path -replace "\\", "/").Trim("/"))
}

function Get-RelativePath {
    param(
        [string]$BasePath,
        [string]$FullPath
    )

    $baseFull = [System.IO.Path]::GetFullPath($BasePath).TrimEnd("\", "/")
    $candidate = [System.IO.Path]::GetFullPath($FullPath)

    if ($candidate.StartsWith($baseFull, [System.StringComparison]::OrdinalIgnoreCase)) {
        return (($candidate.Substring($baseFull.Length).TrimStart("\", "/")) -replace "\\", "/")
    }

    return $candidate
}

function Test-Ignored {
    param(
        [string]$RelativePath,
        [string[]]$Ignores
    )

    $relative = Normalize-PathText $RelativePath
    $segments = @($relative -split "/")

    foreach ($ignore in $Ignores) {
        $normalized = Normalize-PathText $ignore
        if ($relative.Equals($normalized, [System.StringComparison]::OrdinalIgnoreCase)) {
            return $true
        }
        if ($relative.StartsWith("$normalized/", [System.StringComparison]::OrdinalIgnoreCase)) {
            return $true
        }
        if ($normalized.IndexOf("/") -lt 0) {
            foreach ($segment in $segments) {
                if ($segment.Equals($normalized, [System.StringComparison]::OrdinalIgnoreCase)) {
                    return $true
                }
            }
        }
    }

    return $false
}

$targetRoot = (Resolve-Path -LiteralPath $Root).Path
$runDir = Join-Path $targetRoot $OutDir
New-Item -ItemType Directory -Force -Path $runDir | Out-Null

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$commands = New-Object System.Collections.Generic.List[object]

$files = Get-ChildItem -LiteralPath $targetRoot -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object {
        $relative = Get-RelativePath $targetRoot $_.FullName
        -not (Test-Ignored $relative $IgnoredDirectories) -and
        $IncludeExtensions -contains $_.Extension
    }

foreach ($file in $files) {
    $relative = Get-RelativePath $targetRoot $file.FullName
    $lines = Get-Content -LiteralPath $file.FullName
    $insideFence = $false
    $fenceLang = ""
    $fenceStart = 0
    $buffer = New-Object System.Collections.Generic.List[string]

    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]

        if (-not $insideFence -and $line -match '^```\s*([A-Za-z0-9_-]+)?\s*$') {
            $insideFence = $true
            $fenceLang = $Matches[1]
            $fenceStart = $i + 1
            $buffer.Clear()
            continue
        }

        if ($insideFence -and $line -match '^```\s*$') {
            $insideFence = $false
            $lang = if ([string]::IsNullOrWhiteSpace($fenceLang)) { "" } else { $fenceLang.ToLowerInvariant() }
            if ($lang -in @("bash", "sh", "shell", "zsh", "powershell", "pwsh", "ps1", "cmd", "text", "")) {
                $content = ($buffer -join "`n").Trim()
                if ($content.Length -gt 0) {
                    $commands.Add([ordered]@{
                        file = $relative
                        line = $fenceStart
                        language = $lang
                        command = $content
                    })
                }
            }
            $buffer.Clear()
            continue
        }

        if ($insideFence) {
            $buffer.Add($line)
        }
    }
}

$jsonPath = Join-Path $runDir "$timestamp-markdown-commands.json"
$mdPath = Join-Path $runDir "$timestamp-markdown-commands.md"

$commands | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $jsonPath -Encoding UTF8

$report = New-Object System.Collections.Generic.List[string]
$report.Add("# Markdown Command Scan")
$report.Add("")
$report.Add("Root: $targetRoot")
$generatedAt = (Get-Date).ToString("o")
$report.Add("Generated: $generatedAt")
$report.Add("")
$report.Add("Commands found: $($commands.Count)")
$report.Add("")
$report.Add("| File | Line | Language | Command |")
$report.Add("|---|---:|---|---|")

foreach ($cmd in $commands) {
    $singleLine = (($cmd.command -replace "`r", "") -replace "`n", "<br>") -replace "\|", "\|"
    $report.Add("| $($cmd.file) | $($cmd.line) | $($cmd.language) | $singleLine |")
}

$report | Set-Content -LiteralPath $mdPath -Encoding UTF8

Write-Host "Markdown command scan complete."
Write-Host "JSON: $jsonPath"
Write-Host "Markdown: $mdPath"
Write-Host "Commands found: $($commands.Count)"
