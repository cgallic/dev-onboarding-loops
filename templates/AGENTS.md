# Agent Instructions

This file is for AI coding agents and human developers working with agents.

## Project Contract

- Read `START_HERE.md` before making changes.
- Prefer existing project patterns over new abstractions.
- Keep changes scoped to the assigned subsystem.
- Run the listed verification command before declaring work done.
- Update the friction log when setup or workflow instructions are wrong.

## Search

Use fast, scoped search first. Avoid scanning generated folders, dependencies, build output, archives, and private scratch space.

## Editing

- Do not rewrite unrelated files.
- Do not change environment secrets.
- Do not run destructive git commands.
- Do not modify production deploy paths unless the task explicitly requires it.

## Handoff

Every non-trivial change should end with:

- What changed.
- Files touched.
- Verification performed.
- Remaining risk.
- Follow-up needed.

Use `docs/onboarding/handoff.md` when available.

## Onboarding Loop

If you discover stale setup instructions, missing commands, or confusing repo structure, update one of:

- `START_HERE.md`
- `docs/onboarding/friction-log.md`
- `docs/onboarding/first-ticket-ladder.md`
- The relevant subsystem README
