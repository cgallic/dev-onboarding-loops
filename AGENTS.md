# Agent Instructions

This repo is an open-source toolkit for local-first developer onboarding loops.

## Work Style

- Keep the project generic. Do not make it specific to any private repo, company, client, or internal workflow.
- Prefer plain Markdown and zero-dependency PowerShell.
- Keep examples anonymized and reusable.
- Treat onboarding as a repair loop, not analytics theater.
- Do not add hosted transcript ingestion as a default requirement.

## Editing Rules

- Do not commit `.onboarding-runs/`.
- Do not include secrets, private customer records, local credentials, or private transcripts.
- Keep scripts Windows-friendly.
- Keep docs ASCII-only unless there is a strong reason.
- When adding a feature, update `README.md`, `START_HERE.md`, or `docs/adoption-playbook.md` if discoverability changes.

## Verification

Before declaring changes done, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1 -Root .\examples\minimal-target
```

If Markdown command scanning is available, also run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\markdown-command-scan.ps1
```

## Handoff

Report:

- Files changed.
- Checks run.
- Any remaining warnings.
- Whether docs, scripts, or templates changed.
