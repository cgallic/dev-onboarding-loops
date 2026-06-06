# Repo Map

Use this to help new developers choose the right subsystem.

## Subsystems

| Subsystem | Path | Purpose | Owner | First Workflow |
|---|---|---|---|---|
| Web app | `apps/web` | Main product UI | Platform | Run `pnpm dev` |
| API | `apps/api` | Backend services | Platform | Run tests |
| Docs | `docs` | Project knowledge | Maintainers | Patch stale setup |

## High-Risk Areas

| Area | Why Risky | Who Can Approve |
|---|---|---|
| Production deploy | Can affect users | Lead engineer |
| Database migrations | Can affect data | Backend owner |
| Auth/billing | Security and revenue risk | Product + engineering |

## Generated or Scratch Areas

| Path | Rule |
|---|---|
| `node_modules` | Never edit |
| `dist` / `build` | Generated output |
| `.onboarding-runs` | Local reports; usually ignored |

## Useful Entry Points

| Task | Start Here |
|---|---|
| Run setup | `START_HERE.md` |
| Pick starter work | `docs/onboarding/first-ticket-ladder.md` |
| Report friction | `docs/onboarding/friction-log.md` |
| Work with agents | `AGENTS.md` |
