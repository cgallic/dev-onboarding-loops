# Start Here

Dev Onboarding Loops is a local-first onboarding system for software repositories.

Use it to install a repeatable onboarding loop into another repo:

```text
doctor checks -> first ticket -> friction log -> handoff -> artifact patch
```

## First 10 Minutes

1. Read `README.md`.
2. Run the doctor against this repo.
3. Run the doctor against the minimal target example.
4. Read `docs/adoption-playbook.md`.
5. Copy the templates into a real target repo.

## Commands

Run the doctor:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1
```

Run against the minimal example:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1 -Root .\examples\minimal-target
```

Install the onboarding kit into another repo:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Target E:\path\to\repo
```

Record a local event:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\record-event.ps1 -Source human -Type friction -Summary "Example friction."
```

## Key Docs

| Doc | Purpose |
|---|---|
| `docs/practice.md` | Operating model |
| `docs/adoption-playbook.md` | Install path for an existing repo |
| `docs/doctor.md` | Doctor configuration |
| `docs/recursive-loops.md` | Feedback loops and cadence |
| `docs/openbrain-patterns.md` | Event memory and self-repair model |
| `docs/research-and-comps.md` | Competitive and research landscape |
| `docs/maturity-model.md` | Scoring rubric |

## Do Not Add

- Private transcripts.
- Customer data.
- Secrets.
- Hosted analytics requirements.
- Repo-specific client details.

The default path should stay local, inspectable, and useful without a SaaS.
