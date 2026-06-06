# Handoff

Use this when work moves from one person or agent to another. Keep it factual. Link evidence when possible. Do not include secrets, private customer data, or credentials.

## Context

| Field | Value |
|---|---|
| Date | YYYY-MM-DD |
| Author | name or agent |
| Repo / Subsystem | repo, app, package, theme, service |
| Task | issue, ticket, request, or short description |
| Status | Done, Ready for review, Blocked, Paused |

## Summary

What changed in one to three sentences?

## Files Touched

| Path | Why |
|---|---|
| `path/to/file` | Short reason |

## Event Log

Record the important events from this work.

| Time / Order | Event | Evidence | Impact |
|---|---|---|---|
| 1 | Started from `START_HERE.md` | command, link, or note | none / slowed / blocked |
| 2 | Found setup drift | command output summary | slowed |

## Decisions

| Decision | Why | Alternatives Considered | Revisit Trigger |
|---|---|---|---|
| Chosen path | Reason | Other path | When this should be reviewed |

## Verification

| Check | Command or Manual Step | Result |
|---|---|---|
| Build / test / lint / smoke | `command here` | Pass, fail, or not run |

If a check was not run, state why.

## Risks

| Risk | Likelihood | Impact | Mitigation or Owner |
|---|---|---|---|
| What could still break | Low / Medium / High | Low / Medium / High | Next action |

## Friction Found

Add any onboarding or workflow friction discovered while doing the task.

| Step | Expected | Actual | Proposed Artifact Update | Owner |
|---|---|---|---|---|
| Run setup | Expected result | Actual result | `START_HERE.md` / doctor / first-ticket ladder | owner |

Write `None` if no friction was found.

## Memory Updates

What durable repo memory should change because of this work?

- Wiki memory: `START_HERE.md`, README, subsystem doc, or architecture note.
- Decision memory: decision log, ADR, or this handoff.
- Agent memory: `AGENTS.md` or agent-specific instructions.
- Doctor memory: scripted check, fixture, or command validation.

## Follow-Up

| Next Action | Owner | Due / Trigger |
|---|---|---|
| Action or `None` | owner | date, event, or `None` |
