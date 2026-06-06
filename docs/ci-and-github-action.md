# CI And Drift Checks

Dev Onboarding Loops starts locally, but it can also run in CI.

The included GitHub Action runs:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1 -SkipCommandChecks
powershell -ExecutionPolicy Bypass -File .\scripts\markdown-command-scan.ps1
```

The doctor checks repo shape without running configured commands in CI. The Markdown command scanner extracts fenced shell and PowerShell snippets into a report without executing them.

## Why Scan Commands Without Running Them

Documentation drift often starts when commands are copied into Markdown and forgotten.

The scanner gives maintainers an inventory:

- Which docs contain commands.
- Where each command starts.
- Which language fence was used.
- Whether commands are duplicated or stale.

It does not execute anything. Execution belongs in explicit doctor checks, tests, or CI jobs where the team has chosen the blast radius.

## Add The Workflow

Copy `.github/workflows/onboarding-doctor.yml` into a target repo.

The workflow runs on pull requests and manual dispatch. It uploads `.onboarding-runs/` as an artifact.

## Local Run

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\markdown-command-scan.ps1
```

Run against another repo:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\markdown-command-scan.ps1 -Root E:\path\to\repo
```

## Promotion Path

Use scan output to decide which commands deserve real checks.

1. Extract commands.
2. Identify commands that are part of setup or verification.
3. Add those commands to `onboarding-config.json`.
4. Keep destructive, production, deploy, or credential commands out of automatic checks.
