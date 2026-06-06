# Onboarding Friction Log

Capture friction while it is fresh. This log tracks where the system failed to explain itself. It is not a performance record.

## How to Use This Log

1. Add an open entry whenever setup, navigation, verification, or handoff work becomes confusing.
2. Assign an owner who can close the loop.
3. Close the entry only when an artifact changes or the team explicitly accepts the complexity.
4. Promote repeated friction into `START_HERE.md`, the doctor script, the first-ticket ladder, or `AGENTS.md`.

## Open Friction

| ID | Date | Source | Step | Expected | Actual | Impact | Owner | Status | Proposed Outcome |
|---|---|---|---|---|---|---|---|---|---|
| F-001 | YYYY-MM-DD | new dev / agent / CI / review | Run doctor | All checks pass | Missing `.env.example` | Blocked | owner | Open | Script patch |

## Resolved Friction

| ID | Date Opened | Date Closed | Step | Root Cause | Fix | Artifact Updated | Evidence |
|---|---|---|---|---|---|---|---|
| F-001 | YYYY-MM-DD | YYYY-MM-DD | Run setup | Missing env example | Added setup note | `START_HERE.md` | PR, commit, handoff, or command |

## Accepted Complexity

Use this section when friction is real but should not be removed.

| ID | Date | Complexity | Why It Stays | How New Developers Detect It | Revisit Trigger |
|---|---|---|---|---|---|
| AC-001 | YYYY-MM-DD | Local database restore takes 30 minutes | Mirrors production data model | Doctor warns before restore | Faster fixture exists |

## Recurring Patterns

Review this section weekly or monthly.

| Pattern | Seen In | Count | Next Durable Fix | Owner |
|---|---|---:|---|---|
| Stale command in docs | F-001, F-004 | 2 | Add command check to doctor | owner |

## Closure Rules

- Do not blame the developer for unclear setup.
- Do not close entries because the original person found a workaround.
- Do not paste secrets, customer records, private transcripts, or credentials.
- Link to PRs, commits, handoffs, or command summaries when possible.
- If the same friction appears three times, create a durable check or warning.
- If the issue reflects real complexity, move it to Accepted Complexity and explain how to detect it early.

## Outcome Types

Use one of these outcomes for every entry:

- Doc patch.
- Script patch.
- First-ticket update.
- Agent instruction update.
- Accepted complexity.
- No action, only when the entry was invalid or duplicated.
