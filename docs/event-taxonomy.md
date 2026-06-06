# Event Taxonomy

Teams can use this taxonomy if they want to store onboarding activity as structured events.

## Sources

| Source | Meaning |
|---|---|
| `doctor` | Automated setup or repo check. |
| `human` | Manual note by a developer or manager. |
| `agent` | Agent-generated analysis or patch suggestion. |
| `ci` | Scheduled or pull-request check. |
| `first-ticket` | Starter task outcome. |
| `handoff` | Work summary or transfer. |
| `review` | Human review of memory, docs, or decisions. |

## Types

| Type | Meaning |
|---|---|
| `check` | A single pass/warn/fail/info result. |
| `friction` | A blocker, confusing step, or mismatch. |
| `decision` | A reviewed team choice. |
| `instruction` | Something new developers should follow. |
| `handoff` | Summary of completed or paused work. |
| `patch` | A doc/script/code change that repairs onboarding. |
| `drift` | Difference between docs and repo reality. |
| `review` | Assessment of a prior event or artifact. |
| `promotion` | Evidence promoted into a decision or instruction. |
| `suppression` | Noisy or obsolete finding retired. |

## Payload Examples

### Friction

```json
{
  "summary": "The setup guide points to apps/saas, but the folder has no package.json.",
  "expected": "pnpm dev works from apps/saas",
  "actual": "package.json missing",
  "artifact": "START_HERE.md",
  "owner": "platform",
  "status": "open"
}
```

### Decision

```json
{
  "summary": "Node 20 is the supported local runtime.",
  "evidence": ["doctor:20260606-0100", "ci:node-version"],
  "reviewed_by": "lead-dev",
  "instruction_targets": ["START_HERE.md", "AGENTS.md"]
}
```

### First Ticket Outcome

```json
{
  "summary": "First UI copy ticket merged after local setup friction was resolved.",
  "tier": 2,
  "subsystem": "webapp",
  "verification": "pnpm lint",
  "time_to_first_pr_hours": 7,
  "friction_ids": ["friction-abc123"]
}
```

## Promotion Rule

Raw findings are evidence. Promote them only when:

- A human confirms them.
- A trusted automated check repeats them.
- They are backed by a merged patch.

This prevents a stray agent guess from becoming onboarding law.
