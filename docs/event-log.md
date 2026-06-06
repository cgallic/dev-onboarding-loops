# Local Event Log

Markdown is enough for many teams. When onboarding gets busier, add a tiny event log.

The event log is an append-only JSONL file at:

```text
.onboarding-runs/events.jsonl
```

Each line is one event:

```json
{"ts":"2026-06-06T06:00:00Z","source":"human","type":"friction","actor":"alex","summary":"Setup guide pointed to a missing package file.","payload":{"path":"apps/saas/package.json"}}
```

This is the smallest useful version of the open-brain pattern:

- Raw events are source material.
- Summaries and docs are views.
- Corrections are new events.
- Promotion to instructions requires review.

## Record an Event

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\onboarding\record-event.ps1 `
  -Source human `
  -Type friction `
  -Summary "Setup guide points to a missing package file." `
  -PayloadJson '{"path":"apps/saas/package.json","status":"open"}'
```

## Summarize Events

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\onboarding\summarize-events.ps1
```

This writes:

```text
.onboarding-runs/events-summary.md
```

## Suggested Event Flow

```text
doctor check
  -> drift event
  -> friction event
  -> decision event
  -> patch event
  -> promotion event
```

## Promotion Rule

Do not turn raw observations into instructions automatically.

Use this rule:

| Event | Default Grade | Can Become Instruction? |
|---|---|---|
| Agent observation | Evidence | After human review |
| Doctor check | Evidence | After repeated pass/fail confirms |
| Human decision | Decision | Yes |
| Merged doc patch | Instruction | Yes |
| First-ticket handoff | Evidence | After review |

This keeps the system from calcifying bad guesses.

## When to Move to SQLite

JSONL is enough until you need:

- Querying across many repos.
- Event deduplication.
- Recall traces.
- Governance states.
- Long-term analytics.

At that point, use the same taxonomy from `docs/event-taxonomy.md` in SQLite or another local database.
