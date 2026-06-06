# Example Audit: Large Monorepo

This example is based on a large agency-style workspace with many client sites, scripts, docs, temporary folders, and AI-agent workflows. It is intentionally generalized. Do not copy private client records, credentials, transcripts, or proprietary content into onboarding templates.

## Audit Frame

The goal was to answer five onboarding questions:

1. Can a new developer find the correct entry point?
2. Can they prove local setup with a doctor script?
3. Can they pick a first ticket without private context?
4. Can they tell source files from generated, scratch, or temporary files?
5. Does each onboarding failure update repo memory?

## What Was Strong

- Rich training docs already existed.
- Architecture references were present.
- Daily workflow docs covered common commands.
- Agent instructions existed.
- Handoffs captured many real production lessons.
- Domain knowledge was organized by function and channel.
- Several subsystems had enough structure for safe first-ticket work.

## What Was Missing

- No single `START_HERE.md` for a new developer.
- No doctor script to validate setup and repo shape.
- No first-ticket ladder by subsystem.
- Docs contained drift from the actual checkout.
- Handoffs existed, but were not feeding a recursive onboarding process.
- The repo was very dirty, so new developers had no simple way to distinguish source from scratch.
- Agent instructions did not consistently name ownership boundaries.
- Decisions were embedded in chats and handoffs instead of durable decision memory.

## Example Event Log

| ID | Source | Step | Expected | Actual | Impact | Outcome |
|---|---|---|---|---|---|---|
| LM-001 | New developer | Find first file | One obvious onboarding entry point | Multiple docs competed for attention | Slowed | Add `START_HERE.md` |
| LM-002 | Agent | Verify commands | Documented app command exists | Referenced manifest was missing from checkout | Blocked | Add doctor command check |
| LM-003 | Maintainer | Pick first ticket | Ticket touches one safe subsystem | Candidate required cross-repo context | Risky | Add first-ticket ladder |
| LM-004 | Review | Read handoffs | Lessons become reusable memory | Handoffs stayed chronological only | Slowed | Summarize recurring lessons into wiki memory |
| LM-005 | Agent | Search workspace | Relevant source is easy to isolate | Temporary and generated folders appeared source-like | Confusing | Document source vs scratch boundaries |

## Example Drift

The onboarding docs said a web app should run with a package-manager dev command, but the checkout did not include that app's manifest in the expected location. A doctor script should catch this immediately and report:

```text
FAIL docs mention app/package.json, but the file is missing.
NEXT update START_HERE.md or restore the manifest.
```

That failure should create a friction entry. It should not become a private explanation repeated in chat.

## Recommended Open Brain Setup

```text
START_HERE.md
AGENTS.md
docs/onboarding/friction-log.md
docs/onboarding/first-ticket-ladder.md
docs/onboarding/decisions.md
docs/onboarding/handoffs/
scripts/onboarding/doctor.ps1
```

## Recommended First Loop

1. Add `START_HERE.md` with repo purpose, subsystem map, commands, and danger zones.
2. Add `scripts/onboarding/doctor.ps1` to check required tools, expected folders, manifests, and env examples.
3. Add `docs/onboarding/first-ticket-ladder.md` with read-only, low-risk, and small functional tasks.
4. Add `docs/onboarding/friction-log.md` using event-log fields.
5. Require every onboarding handoff to include verification, decisions, risks, and friction found.
6. Add a monthly drift review that compares docs to repo reality.

## First-Ticket Ladder Example

| Tier | Example Ticket | Verification | Exclusions |
|---|---|---|---|
| 1 | Map one subsystem and identify its owner docs | Maintainer accepts subsystem map | No code changes |
| 1 | Run doctor and log all real drift | Friction entries created | No production access |
| 2 | Fix one stale command in onboarding docs | Command checked locally | No deploy scripts |
| 2 | Label one scratch or generated folder in docs | New label appears in source map | No deletion |
| 3 | Add one doctor check for a known missing manifest | Doctor fails and passes correctly | No secret checks |

## Decision Memory Examples

| Decision | Reason | Revisit Trigger |
|---|---|---|
| Keep onboarding local-first | Workspace may include sensitive client and operational context | A reviewed hosted process exists with privacy controls |
| Use scoped search instructions | Large workspaces can be noisy and slow to scan | Repo is split into smaller packages |
| Require handoffs after first tickets | Handoffs convert new-developer learning into repo memory | First-ticket completion no longer reveals friction |

## Monthly Drift Review

Run this review once per month:

1. Check that documented commands exist.
2. Check that referenced folders still exist.
3. Check that first-ticket items avoid credentials and deploy paths.
4. Check that agent instructions match human onboarding docs.
5. Check that repeated friction has a durable fix or accepted-complexity note.
6. Archive resolved friction entries after the artifact update is linked.

## Expected Outcome

After one month, the repo should have:

- One obvious starting point.
- A doctor script that makes setup failure legible.
- First tickets that produce real value without private context.
- A friction log that functions as an onboarding backlog.
- Handoffs that capture decisions and verification.
- A recurring drift review that repairs repo memory before it goes stale.
