# Adoption Playbook

Use this playbook to install Dev Onboarding Loops into an existing repo.

## Phase 0: Baseline

Time: 30-60 minutes.

1. Copy `scripts/doctor.ps1` into `scripts/onboarding/doctor.ps1`.
2. Run the doctor.
3. Save the report.
4. Score the repo with `docs/maturity-model.md`.
5. Write down the top five onboarding risks.

Do not fix everything yet. First make the mess visible.

## Phase 1: One Entry Point

Time: 1-2 hours.

1. Copy `templates/START_HERE.md`.
2. Fill in the repo purpose.
3. List required tools.
4. List the primary commands.
5. List dangerous areas.
6. Link to the first-ticket ladder.

The entry point should fit on one screen plus tables. New developers should not need a treasure map to find the treasure map.

## Phase 2: First-Ticket Ladder

Time: 1 hour.

1. Copy `templates/first-ticket-ladder.md`.
2. Add three read-only tasks.
3. Add three low-risk code or content tasks.
4. Add one small functional task.
5. Add verification for every row.

Every starter ticket should reduce future onboarding cost.

## Phase 3: Friction Capture

Time: 30 minutes.

1. Copy `templates/friction-log.md`.
2. Add owners.
3. Add a rule that setup blockers must be logged.
4. Review open friction weekly.

Do not let friction become a complaint pile. It is a repair queue.

## Phase 4: Agent Contract

Time: 30-60 minutes.

1. Copy `templates/AGENTS.md`.
2. Add repo-specific search rules.
3. Add safe edit boundaries.
4. Add verification commands.
5. Require agents to update friction or docs when they discover drift.

Agents should make onboarding memory better, not just consume it.

## Phase 5: Recursive Maintenance

Time: ongoing.

Weekly:

- Run the doctor.
- Close or update friction entries.
- Refresh first-ticket candidates.
- Patch one stale instruction.

Monthly:

- Re-score maturity.
- Review first-ticket outcomes.
- Archive resolved friction.
- Promote repeated lessons into `START_HERE.md` or `AGENTS.md`.

## Organizational Rollout

Start with one repo. After the loop works:

1. Create a shared onboarding template repo.
2. Add one doctor config per repo.
3. Track maturity scores across repos.
4. Share the best first-ticket patterns.
5. Let each repo keep its own local instructions.

Avoid forcing one giant company onboarding doc. The useful context lives near the code.
