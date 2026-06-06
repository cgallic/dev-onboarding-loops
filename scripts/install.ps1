param(
    [string]$Target = (Get-Location).Path,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$sourceRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$targetRoot = (Resolve-Path -LiteralPath $Target).Path

function Copy-Template {
    param(
        [string]$Source,
        [string]$Destination
    )

    $src = Join-Path $sourceRoot $Source
    $dst = Join-Path $targetRoot $Destination
    $dstDir = Split-Path -Parent $dst

    New-Item -ItemType Directory -Force -Path $dstDir | Out-Null

    if ((Test-Path -LiteralPath $dst) -and -not $Force) {
        Write-Host "skip existing: $Destination"
        return
    }

    Copy-Item -LiteralPath $src -Destination $dst -Force
    Write-Host "installed: $Destination"
}

Copy-Template "templates/START_HERE.md" "START_HERE.md"
Copy-Template "templates/AGENTS.md" "AGENTS.md"
Copy-Template "templates/first-ticket-ladder.md" "docs/onboarding/first-ticket-ladder.md"
Copy-Template "templates/friction-log.md" "docs/onboarding/friction-log.md"
Copy-Template "templates/handoff.md" "docs/onboarding/handoff.md"
Copy-Template "templates/onboarding-review.md" "docs/onboarding/onboarding-review.md"
Copy-Template "templates/decision-log.md" "docs/onboarding/decision-log.md"
Copy-Template "templates/repo-map.md" "docs/onboarding/repo-map.md"
Copy-Template "scripts/doctor.ps1" "scripts/onboarding/doctor.ps1"
Copy-Template "scripts/record-event.ps1" "scripts/onboarding/record-event.ps1"
Copy-Template "scripts/summarize-events.ps1" "scripts/onboarding/summarize-events.ps1"

Write-Host ""
Write-Host "Dev Onboarding Loops installed into:"
Write-Host $targetRoot
Write-Host ""
Write-Host "Next:"
Write-Host "  powershell -ExecutionPolicy Bypass -File .\scripts\onboarding\doctor.ps1"
Write-Host "  edit START_HERE.md"
Write-Host "  assign one item from docs\onboarding\first-ticket-ladder.md"
