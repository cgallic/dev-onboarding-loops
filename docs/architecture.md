# Architecture

Dev Onboarding Loops uses a simple architecture:

```text
repo reality
  -> doctor checks
  -> onboarding events
  -> friction log
  -> decisions
  -> doc/script patches
  -> first-ticket outcomes
  -> maturity score
```

The system should be useful before it has a database. The default implementation writes Markdown and JSON reports. Teams can later add SQLite, dashboards, MCP tools, or CI jobs without changing the core practice.

## Layers

### 1. Reality Layer

The reality layer is the current repo and machine state:

- Files and folders.
- Manifests.
- Tool versions.
- Environment examples.
- Commands.
- Build and test behavior.
- Git status.

The doctor reads this layer. It does not trust docs blindly.

### 2. Evidence Layer

The evidence layer is made of generated reports and human notes:

- Doctor reports.
- Friction log entries.
- First-ticket handoffs.
- Verification outputs.
- Onboarding reviews.

Evidence should be append-friendly. Prefer adding a new entry over rewriting history.

### 3. Decision Layer

The decision layer explains what the team now believes:

- Required tools.
- Supported setup path.
- Accepted test commands.
- Dangerous areas.
- First-ticket ladder.
- Known intentional friction.

Decisions belong in `START_HERE.md`, `AGENTS.md`, subsystem docs, and decision logs.

### 4. Repair Layer

The repair layer turns evidence into changed artifacts:

- Doc patches.
- Script patches.
- Config patches.
- New first-ticket items.
- Removed stale instructions.

The loop closes only when something changes or the team explicitly accepts the friction.

## Local-First Event Model

For small teams, Markdown is enough. For heavier usage, model onboarding as events.

Minimum event fields:

| Field | Purpose |
|---|---|
| `ts` | When the event happened. |
| `source` | `doctor`, `human`, `agent`, `ci`, `first-ticket`. |
| `type` | `check`, `friction`, `decision`, `handoff`, `patch`, `review`. |
| `actor` | Person, agent, or stable fingerprint. |
| `summary` | One clear sentence. |
| `payload` | Structured details. |

This mirrors the open-brain pattern: raw events are truth, docs and dashboards are rebuildable views.

## Governance

Not all onboarding memory is equal.

| Grade | Meaning | Example |
|---|---|---|
| Evidence | Can be cited, not blindly followed. | "pnpm install failed on Windows." |
| Decision | Team has accepted it. | "Node 20 is required." |
| Instruction | New developers should follow it. | "Run `pnpm dev` from `apps/web`." |

Agent-generated observations should start as evidence. They become instructions only after human review or a trusted import path.

## Recall Trace for Onboarding

When an agent or developer uses onboarding docs, log which artifact helped.

Useful questions:

- Which doc gets opened but never resolves blockers?
- Which command appears in docs but fails in practice?
- Which first-ticket type produces the fastest first merge?
- Which subsystem creates the most access friction?

This is the onboarding equivalent of recall traces: the system learns which memory is actually useful.

## Failure Modes

### Beautiful Docs, Broken Setup

Fix: doctor checks run before docs are trusted.

### Endless Friction Log

Fix: every open friction item has an owner and one of three outcomes: patch, accepted complexity, or removed requirement.

### Agent Writes Become Law

Fix: agent findings are evidence-grade until reviewed.

### First Tickets Are Fake Work

Fix: every first ticket must have a real verification step and real value.

### Stale Repo Shape

Fix: schedule a drift scan that compares docs, manifests, and current folders.
