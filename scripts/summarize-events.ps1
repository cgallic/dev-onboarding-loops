param(
    [string]$Root = (Get-Location).Path,
    [string]$EventFile = ".onboarding-runs/events.jsonl",
    [string]$OutFile = ".onboarding-runs/events-summary.md"
)

$ErrorActionPreference = "Stop"

$targetRoot = (Resolve-Path -LiteralPath $Root).Path
$eventPath = Join-Path $targetRoot $EventFile
$outPath = Join-Path $targetRoot $OutFile
$outDir = Split-Path -Parent $outPath
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

if (-not (Test-Path -LiteralPath $eventPath)) {
    throw "No onboarding event file found at $eventPath"
}

$events = Get-Content -LiteralPath $eventPath |
    Where-Object { $_.Trim().Length -gt 0 } |
    ForEach-Object { $_ | ConvertFrom-Json }

$byType = $events | Group-Object type | Sort-Object Name
$bySource = $events | Group-Object source | Sort-Object Name
$recent = $events | Sort-Object ts -Descending | Select-Object -First 20

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add("# Onboarding Event Summary")
$lines.Add("")
$lines.Add("Generated: $((Get-Date).ToString("o"))")
$lines.Add("")
$lines.Add("Total events: $($events.Count)")
$lines.Add("")
$lines.Add("## By Type")
$lines.Add("")
$lines.Add("| Type | Count |")
$lines.Add("|---|---:|")
foreach ($group in $byType) {
    $lines.Add("| $($group.Name) | $($group.Count) |")
}
$lines.Add("")
$lines.Add("## By Source")
$lines.Add("")
$lines.Add("| Source | Count |")
$lines.Add("|---|---:|")
foreach ($group in $bySource) {
    $lines.Add("| $($group.Name) | $($group.Count) |")
}
$lines.Add("")
$lines.Add("## Recent Events")
$lines.Add("")
$lines.Add("| Time | Source | Type | Actor | Summary |")
$lines.Add("|---|---|---|---|---|")
foreach ($event in $recent) {
    $summary = ($event.summary -replace "\|", "\|")
    $lines.Add("| $($event.ts) | $($event.source) | $($event.type) | $($event.actor) | $summary |")
}

$lines | Set-Content -LiteralPath $outPath -Encoding UTF8

Write-Host "wrote summary: $outPath"
