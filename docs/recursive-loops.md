# Recursive Onboarding Loops

Recursive onboarding means the onboarding system updates itself from real onboarding evidence.

The loop is simple:

```text
experience -> event log -> decision -> artifact patch -> review -> next experience
```

If a new developer hits friction and nothing in the repo changes, the loop stayed open.

## Loop Artifacts

Every repo needs five lightweight artifacts.

| Artifact | Purpose | Typical Location |
|---|---|---|
| Event log | Records what happened during setup, first tickets, reviews, and incidents | `docs/onboarding/friction-log.md` |
| Wiki memory | Stores stable knowledge that should survive one person's memory | `START_HERE.md`, subsystem READMEs |
| Decision log | Captures choices, tradeoffs, and accepted complexity | `docs/onboarding/decisions.md` or handoffs |
| Handoff | Transfers current state, verification, risk, and next action | `docs/onboarding/handoffs/` |
| Review cadence | Forces drift detection and self-repair on a schedule | Calendar, CI, or recurring checklist |

Keep these artifacts small. The goal is not a perfect wiki. The goal is a repo that learns from use.

## Event Log Model

Capture events while they are fresh.

An event is any observable mismatch between expectation and reality:

- Setup command failed.
- Documentation pointed to a missing directory.
- Required credentials were unclear.
- A first ticket touched more systems than expected.
- A developer needed private context to finish a public task.
- An agent found stale instructions.
- A review identified recurring confusion.

Each event should answer:

| Field | Question |
|---|---|
| Date | When did this happen? |
| Source | New developer, maintainer, agent, CI, support, review |
| Step | What was the person or tool trying to do? |
| Expected | What did the repo imply should happen? |
| Actual | What happened instead? |
| Impact | Blocked, slowed, confusing, risky, harmless |
| Owner | Who can close the loop? |
| Outcome | Doc patch, script patch, first-ticket update, accepted complexity |

Do not turn the event log into surveillance. It tracks system friction, not personal performance.

## Weekly Loop

Run this once per active onboarding cycle or once per week in a fast-moving repo.

1. Run the onboarding doctor from a clean-ish checkout.
2. Review new friction events and failed checks.
3. Patch one doc, script, template, or first-ticket item.
4. Close entries only when the artifact changed or the team explicitly accepts the complexity.
5. Pick or refresh first-ticket candidates from recent low-risk work.
6. Add one handoff note if context moved from a person into the repo.

Output:

- Updated friction log.
- One merged or proposed onboarding patch.
- Current first-ticket list.

## Per-New-Developer Loop

Run this for every person joining the repo.

1. Run the doctor before day one.
2. Give the developer a scoped first ticket with a verification command.
3. Capture every blocker in the friction log.
4. Require a handoff before the work is considered done.
5. Patch at least one onboarding artifact from the evidence.
6. Review whether the first ticket was actually safe and useful.

Output:

- Completed or handed-off first ticket.
- Friction entries with owners.
- One improvement to docs, scripts, prompts, or templates.

## Monthly Loop

Run this even when nobody new joined. Repos drift without permission.

1. Re-score the repo with the maturity model.
2. Archive resolved friction entries.
3. Check whether `START_HERE.md` matches the repo shape.
4. Check whether `AGENTS.md` matches the human workflow.
5. Compare documented commands to real manifests and scripts.
6. Review whether first-ticket items still represent real work.
7. Look for repeated friction themes and promote stable fixes into wiki memory.

Output:

- Maturity score.
- Drift report.
- Updated decision or accepted-complexity notes.

## Quarterly Review

Use the quarterly review to remove stale process.

1. Delete obsolete onboarding steps.
2. Collapse duplicate docs.
3. Revisit accepted complexity.
4. Audit whether agents are being asked to infer secrets or private context.
5. Confirm the doctor still checks the most common failure modes.

Output:

- Smaller docs.
- Fewer stale checks.
- Clearer boundaries for humans and agents.

## Agent Loop

Agents can help maintain onboarding, but they need a bounded contract.

Good agent tasks:

- Compare docs to package manifests.
- Find commands mentioned in docs that no longer exist.
- Summarize friction logs into proposed doc patches.
- Generate first-ticket candidates from recent low-risk changes.
- Check whether handoffs include verification evidence.
- Detect drift between `START_HERE.md`, `AGENTS.md`, and subsystem docs.

Bad agent tasks:

- Upload private transcripts by default.
- Infer productivity from surveillance.
- Rewrite all docs without evidence.
- Treat setup failure as user error.
- Invent architecture from filenames alone.
- Copy private client data into reusable templates.

Agent output should be reviewable: changed paths, evidence used, verification run, and risk left behind.

## Drift Detection

Drift is any gap between what the repo says and what the repo does.

Check for:

- Commands documented but missing from manifests.
- Services referenced without local or staging instructions.
- Environment examples that do not match required variables.
- First tickets that now require credentials or cross-repo work.
- Agent instructions that conflict with human setup docs.
- Handoffs that repeat the same unresolved blocker.
- Generated, temporary, or scratch paths presented as source of truth.

Drift checks can be manual, scripted, or agent-assisted. The important part is that drift produces a visible event and an owner.

## Self-Repair Rules

Every onboarding failure should create one of four outcomes:

- A doc patch.
- A script patch.
- A first-ticket update.
- A clear decision to leave the friction in place because it reflects real complexity.

Use the smallest durable fix. A one-line command correction is better than a large rewrite nobody will maintain.

## Closure Checklist

A loop is closed when all of these are true:

- The original event is recorded.
- The root cause is named or explicitly unknown.
- The owner chose one of the four outcomes.
- The changed artifact is linked or listed.
- The next developer can avoid, detect, or understand the issue faster.

If the same friction appears three times, promote it from a one-off log entry into a permanent doctor check, first-ticket warning, or `START_HERE.md` section.
