param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("doctor", "human", "agent", "ci", "first-ticket", "handoff", "review")]
    [string]$Source,

    [Parameter(Mandatory = $true)]
    [ValidateSet("check", "friction", "decision", "instruction", "handoff", "patch", "drift", "review", "promotion", "suppression")]
    [string]$Type,

    [Parameter(Mandatory = $true)]
    [string]$Summary,

    [string]$Actor = $env:USERNAME,
    [string]$PayloadJson = "{}",
    [string]$Root = (Get-Location).Path,
    [string]$OutFile = ".onboarding-runs/events.jsonl"
)

$ErrorActionPreference = "Stop"

$targetRoot = (Resolve-Path -LiteralPath $Root).Path
$eventPath = Join-Path $targetRoot $OutFile
$eventDir = Split-Path -Parent $eventPath
New-Item -ItemType Directory -Force -Path $eventDir | Out-Null

try {
    $payload = $PayloadJson | ConvertFrom-Json
}
catch {
    throw "PayloadJson must be valid JSON."
}

$event = [ordered]@{
    ts = (Get-Date).ToUniversalTime().ToString("o")
    source = $Source
    type = $Type
    actor = $Actor
    summary = $Summary
    payload = $payload
}

($event | ConvertTo-Json -Depth 10 -Compress) | Add-Content -LiteralPath $eventPath -Encoding UTF8

Write-Host "recorded event: $Source/$Type"
Write-Host $eventPath
