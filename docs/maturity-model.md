# Onboarding Maturity Model

Use this to grade a repo before improving it. The score is intentionally repo-native: it rewards visible files, local checks, owned feedback loops, and practical verification over dashboards or transcript analysis.

## Levels

### Level 0: Oral Tradition

Setup lives in people's heads. New developers need private help for nearly every step.

Signals:

- Setup commands are missing or contradictory.
- New developers ask for every command.
- Docs are stale, scattered, or not trusted.
- There is no clear first ticket.
- AI agents need repeated chat context to avoid unsafe edits.

Primary fix: create one entry point and write down the minimum successful path.

### Level 1: Static Docs

The repo has written onboarding material, but the material is not checked against reality.

Signals:

- A README or onboarding doc exists.
- Setup steps are written down.
- Some subsystem docs exist.
- Drift is discovered manually.
- First tickets depend on maintainer judgment.

Primary fix: add a doctor script and turn common setup claims into checks.

### Level 2: Checkable Setup

The repo can prove whether a developer's local setup is ready for a known workflow.

Signals:

- A doctor script verifies tools and repo shape.
- Required commands are listed.
- First tickets have verification steps.
- Missing env files, manifests, or tools are reported clearly.
- Optional services are separated from required setup.

Primary fix: connect setup checks to real first-ticket outcomes.

### Level 3: Closed Feedback Loop

The repo learns from every onboarding run.

Signals:

- Friction is logged during onboarding.
- Docs and scripts are patched after each onboarding cycle.
- Handoffs use a shared template.
- The repo has a clear owner for onboarding quality.
- Repeated friction is treated as backlog, not as a training issue.

Primary fix: make the loop routine through ownership, cadence, and review.

### Level 4: Self-Improving System

Onboarding quality is part of normal engineering maintenance.

Signals:

- The doctor runs in CI, preflight, or on a schedule.
- Docs are checked against manifests and command reality.
- First-ticket outcomes feed the onboarding backlog.
- Agent instructions and human docs stay aligned.
- New developers improve onboarding as part of becoming productive.
- Maturity score changes are reviewed after meaningful repo changes.

Primary fix: keep the system lightweight while expanding coverage.

## Scoring

Score each category from 0 to 2.

| Category | 0 | 1 | 2 |
|---|---|---|---|
| Entry point | None | Exists but incomplete | Clear `START_HERE.md` |
| Product framing | No repo purpose or audience | Purpose exists but lacks workflows | Purpose, users, boundaries, and first workflows are clear |
| Setup verification | Manual | Partial commands | Doctor script with pass, warn, fail, and next actions |
| First ticket | Ad hoc | Suggested | Ladder with gates and verification |
| Friction capture | None | Informal | Logged, owned, and closed by artifact changes |
| Handoffs | Inconsistent | Template exists | Required, reviewed, and short |
| Drift control | None | Manual reviews | Scheduled, CI-backed, or release-gated checks |
| Agent guidance | None | Generic | Repo-specific `AGENTS.md` aligned with human docs |
| Privacy posture | Unclear or transcript-dependent | Some local docs but external analysis assumed | Local-first by default with no private transcript requirement |
| Adoption path | No path | One-time setup instructions | Day 0, week 1, and ongoing operating cadence |

Total:

- 0-5: Level 0
- 6-9: Level 1
- 10-13: Level 2
- 14-17: Level 3
- 18-20: Level 4

## How to Use the Score

Do not use the score as a badge. Use it to choose the next practical improvement.

1. Score the repo before onboarding a new developer.
2. Pick the lowest category that blocks first-ticket success.
3. Make one artifact change: doc, script, template, command, or owner.
4. Run the next onboarding cycle.
5. Re-score only after the artifact is used.

## Evidence Checklist

A category earns a `2` only when there is inspectable evidence in the repo.

Good evidence:

- A working script path.
- A named verification command.
- A first-ticket ladder with definitions of done.
- A friction log entry linked to a fix.
- A handoff from a completed onboarding run.
- `AGENTS.md` instructions that name real repo constraints.

Weak evidence:

- A wiki page no one reviews.
- A meeting recording.
- A chat thread with setup advice.
- A dashboard score with no repo artifact behind it.
- A maintainer saying "ask me if you get stuck."

## Maturity Targets by Team Type

| Team | Practical target | Why |
|---|---|---|
| Solo maintainer | Level 2 | Enough structure to restart work after context loss |
| Small product team | Level 3 | New hires and agents can ship without constant interruption |
| Contractor-heavy team | Level 3 | Safe project-specific entry points reduce access and context risk |
| Platform or multi-repo org | Level 4 | Consistency matters when many repos share maintainers |
| Open-source project | Level 3 | Contributors need clear paths without private support channels |

## Anti-Patterns

- Recording onboarding calls but never patching setup docs.
- Measuring question volume instead of repeated friction.
- Creating a large wiki before proving one first-ticket path.
- Treating production access as day-one setup.
- Letting agent instructions drift away from human onboarding docs.
- Accepting "works on my machine" when the doctor could check it.

The best score is not the most elaborate process. The best score is the smallest system that reliably makes the next developer faster.
