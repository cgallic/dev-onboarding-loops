# Start Here

This is the first file a new developer should read.

## What This Repo Does

Write a two-paragraph explanation:

- What the product/system is.
- Who uses it.
- What the main subsystems are.

## First 30 Minutes

1. Install required tools.
2. Copy environment examples.
3. Run the onboarding doctor.
4. Start the main development target.
5. Pick a first-ticket item.

## Required Tools

| Tool | Version | Check |
|---|---:|---|
| Git | current | `git --version` |
| Node.js | 18+ | `node --version` |
| pnpm | current | `pnpm --version` |
| Python | 3.11+ | `python --version` |

## Main Commands

| Task | Command | Directory |
|---|---|---|
| Install dependencies | `pnpm install` | `.` |
| Run dev server | `pnpm dev` | `.` |
| Run tests | `pnpm test` | `.` |
| Run lint | `pnpm lint` | `.` |
| Run onboarding doctor | `powershell -File scripts/onboarding/doctor.ps1` | `.` |

## First Ticket

Start with `docs/onboarding/first-ticket-ladder.md`.

Pick a task that has:

- One owner.
- One subsystem.
- One verification step.
- One handoff.

## Do Not Touch Yet

List dangerous or high-context areas here:

- Production deploy scripts.
- Database migrations.
- Billing or auth.
- Shared generated files.
- Live customer content.

## Getting Help

Use this order:

1. Run the doctor and read the error.
2. Search existing docs.
3. Ask in the team channel with the doctor output.
4. Update the friction log once the issue is understood.
