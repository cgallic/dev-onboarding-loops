# Open Brain Patterns for Onboarding

An open brain is a local, explicit memory system for a team or repo. It turns scattered context into durable artifacts that humans and agents can read without needing private chats, hidden notebooks, or tribal knowledge.

For onboarding, the open brain has one job: make the next developer start ahead of the last one.

## Pattern Map

| Pattern | Onboarding Use | Durable Artifact |
|---|---|---|
| Event log | Capture what happened during setup and first tickets | Friction log, handoff event section |
| Wiki memory | Store stable facts and current paths | `START_HERE.md`, README, subsystem docs |
| Decision memory | Preserve why a choice was made | Decision log, ADR, handoff decisions |
| Handoff memory | Transfer current task state | Handoff template |
| Review rhythm | Revisit memory before it rots | Weekly, monthly, quarterly loops |
| Drift detection | Compare stated reality to repo reality | Doctor script, agent checks, CI |
| Self-repair | Convert friction into artifact changes | Patches to docs, scripts, first tickets |

## Event Logs

Event logs record evidence before interpretation.

Good entries:

- "The doctor expected `pnpm-lock.yaml`, but this repo uses `package-lock.json`."
- "The first-ticket ladder pointed to a folder that no longer exists."
- "The setup doc said to run tests from the repo root, but tests only ran from `app/`."

Poor entries:

- "Setup was bad."
- "New developer was confused."
- "Agent failed."

An event should include the step, expected result, actual result, and impact. The event does not need a perfect fix on day one.

## Wiki Memory

Wiki memory stores stable, reusable knowledge.

Use it for:

- Repo purpose.
- Subsystem map.
- Main commands.
- Safe first-ticket areas.
- Known dangerous areas.
- Local setup rules.
- Review cadence.

Do not use it for:

- Secrets.
- Temporary debugging notes.
- Private client records.
- Unreviewed speculation.
- Long transcripts.

When a friction entry repeats, promote the stable part into wiki memory.

## Decision Memory

Decision memory explains why the repo is the way it is.

Capture:

- The decision.
- The reason.
- Alternatives considered.
- What would trigger a revisit.
- Where the decision affects onboarding.

Example:

| Decision | Why | Revisit Trigger |
|---|---|---|
| Keep setup in PowerShell for Windows-heavy contributors | Most developers use Windows workstations | Team moves to cross-platform shells |

Decisions prevent future agents and developers from "fixing" intentional complexity.

## Handoff Memory

Handoffs are short state transfers.

A useful handoff says:

- What changed.
- What was verified.
- What failed or was not checked.
- What decisions were made.
- What risk remains.
- What should happen next.

Handoffs should feed the event log. If a handoff repeats known confusion, create or update a friction entry.

## Review Rhythm

Memory decays unless it is reviewed.

Use this cadence:

| Cadence | Question | Output |
|---|---|---|
| Per task | Did this work reveal stale instructions? | Handoff and friction entry |
| Weekly | What friction can we close now? | One artifact patch |
| Monthly | What drift has accumulated? | Maturity score and drift report |
| Quarterly | What process should be deleted or simplified? | Smaller docs and fewer stale checks |

Reviews should produce changes. A review that only creates notes is still open.

## Drift Detection

Drift detection compares memory to reality.

Common checks:

- Commands in docs exist in manifests.
- Referenced folders exist.
- Required environment examples exist.
- First tickets still avoid dangerous areas.
- `AGENTS.md` agrees with `START_HERE.md`.
- Handoffs include verification evidence.
- Generated and scratch folders are clearly labeled.

Drift can be found by humans, scripts, or agents. The output should always be a concrete event with an owner.

## Self-Repair

Self-repair turns a failure into a durable improvement.

Use this repair ladder:

1. Clarify one line in the current doc.
2. Add one doctor check.
3. Update one first-ticket item.
4. Add one decision note for accepted complexity.
5. Rewrite a section only after repeated evidence shows the whole section is wrong.

Prefer the smallest fix that will help the next person.

## Agentic Operating Rules

Agents can maintain an open brain when the contract is explicit.

Agents should:

- Work from assigned files and paths.
- Cite the evidence they used.
- Report changed paths.
- Mark assumptions.
- Avoid private data.
- Leave verification results.
- Prefer patches over broad rewrites.

Agents should not:

- Infer hidden intent from private context.
- Upload transcripts or source by default.
- Treat all stale docs as safe to delete.
- Change secrets or production configuration during onboarding cleanup.
- Replace human decisions with generated policy.

## Minimal Open Brain Setup

Start with these files:

```text
START_HERE.md
AGENTS.md
docs/onboarding/friction-log.md
docs/onboarding/first-ticket-ladder.md
docs/onboarding/decisions.md
docs/onboarding/handoffs/YYYY-MM-DD-task.md
scripts/onboarding/doctor.ps1
```

If that is too much, start with `START_HERE.md`, a friction log, and a handoff template. Add the doctor after the first repeated setup failure.
