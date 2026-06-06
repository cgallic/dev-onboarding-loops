# Dev Onboarding Practice

Developer onboarding should be treated as an operating system, not a reading assignment.

The practice is simple: make the first useful workflow explicit, check it locally, capture every failure, and patch the repo before the next person arrives. It works because it keeps learning inside the codebase instead of outsourcing memory to recordings, chats, or a vendor dashboard.

## Principles

- **Local first:** Run checks on the developer's machine and target repo before sending data anywhere.
- **Repo native:** Store onboarding knowledge in versioned files that code reviewers can inspect.
- **Failure visible:** A broken command, missing env example, or unclear owner should be reported directly.
- **Small loops:** Prefer one closed improvement per onboarding cycle over a large documentation project.
- **No surveillance:** Measure friction through explicit logs and handoffs, not passive transcript mining.
- **Useful first:** The first ticket should improve the product, tests, docs, scripts, or operational clarity.

## Core Artifacts

### 1. Start Here

`START_HERE.md` is the one obvious entry point. It answers:

- What does this repo do?
- Which subsystem should I touch first?
- What should I install?
- What command proves the system works?
- What should I avoid until I understand the blast radius?
- Who owns onboarding fixes?

A strong `START_HERE.md` is short enough to finish and specific enough to act on. Link out to deeper docs instead of turning it into a wiki.

### 2. Doctor

The onboarding doctor is a script that checks the real machine and repo state.

It should verify:

- Required tools are installed.
- Expected folders exist.
- Expected manifests exist.
- Environment examples exist.
- Common commands are discoverable.
- Known drift is visible.
- Optional services are clearly marked optional.

The doctor should never pretend setup worked. Its job is to make failure legible.

Good doctor output says:

- `PASS`: The required check is satisfied.
- `WARN`: The repo can still be explored, but the developer may hit a known limitation.
- `FAIL`: The developer cannot complete the expected workflow yet.
- `NEXT`: The smallest action that resolves the issue or identifies the owner.

### 3. First-Ticket Ladder

The first ticket should be real work with low blast radius.

Good first tickets:

- Touch one subsystem.
- Have a clear verification command.
- Avoid credentials unless the role requires them.
- Produce a visible improvement.
- End with a handoff.
- Fit inside one focused work session.

Bad first tickets:

- Require tribal knowledge.
- Depend on production credentials.
- Span three repos.
- Have no clear definition of done.
- Ask the new developer to "just explore."
- Force broad refactors before the developer knows local patterns.

Use a ladder rather than a single issue. A ladder gives maintainers options when a repo is mid-change:

| Rung | Scope | Example | Verification |
|---|---|---|---|
| 1 | Read and verify | Fix stale setup command | Doctor passes or doc link opens |
| 2 | Small repo artifact | Add missing env example note | Script or lint check passes |
| 3 | Low-risk code | Add test coverage for existing behavior | Targeted test passes |
| 4 | Workflow cleanup | Make a failing local command legible | Doctor reports better status |

### 4. Friction Log

The friction log captures every place where onboarding hurt.

Each entry needs:

- Expected step.
- Actual result.
- Root cause if known.
- Fix owner.
- Follow-up artifact.
- Close condition.

The friction log is the backlog for onboarding quality. It should not become a complaint archive. An entry closes only when a doc, script, template, command, or code path changes.

### 5. Handoff

The handoff turns one developer's learning into the next developer's starting point.

A useful handoff includes:

- What changed.
- What was verified.
- What is still risky or unknown.
- What friction was logged.
- What the next person should do first.

Keep handoffs short. The point is transfer, not performance theater.

### 6. Agent Instructions

`AGENTS.md` should tell AI coding agents how to work safely in the repo.

It should include:

- Owned areas and forbidden areas.
- Search and setup quirks.
- Required verification commands.
- Handoff expectations.
- Privacy and credential rules.
- How to handle dirty worktrees and concurrent edits.

Human docs and agent instructions should stay aligned. When one changes, review the other.

## The Four Loops

### Doctor Loop

Run the doctor before onboarding starts and after major repo changes. Patch docs or scripts when the doctor finds drift.

Minimum cadence:

- Before a new developer starts.
- After dependency upgrades.
- After repo structure changes.
- After setup-related incidents.

### First-Ticket Loop

Every new developer ships one safe ticket. The ticket proves that setup, navigation, verification, and handoff all work.

The maintainer should ask:

- Did the developer know where to start?
- Did the verification command match the actual workflow?
- Did the change require unexpected credentials or private context?
- Did the handoff make the next ticket easier?

### Friction Loop

Every confusing step becomes a tracked entry. Entries close only when a doc, script, template, or code path changes.

Treat repeated friction as system failure, not user failure. If two people trip on the same step, the repo owns the fix.

### Memory Loop

Every completed onboarding cycle updates the repo's memory. This can be `AGENTS.md`, `START_HERE.md`, subsystem docs, a doctor check, a first-ticket ladder, or a handoff template.

The memory loop is what separates this practice from transcript analytics. The artifact changes where future work happens.

## Adoption Playbooks

### Small Team

Start with one repo and one new developer. Add `START_HERE.md`, the doctor, a three-item first-ticket ladder, and a friction log. Review the friction log at the next planning meeting.

### Agency or Client Services

Create a lightweight onboarding kit for each client repo. Keep sensitive client context local. Use first-ticket ladders to isolate safe work from production access, billing systems, and private customer data.

### Platform Team

Standardize the artifact names across services. Let each service own its own commands and risks. Track maturity scores centrally, but keep the source of truth in each repo.

### AI Coding Agents

Use `AGENTS.md` as the agent contract. Pair it with the doctor script and first-ticket ladder so agents can gather local context, make scoped changes, run the accepted checks, and leave useful handoffs without relying on chat history.

## Metrics Without Transcript Mining

Measure onboarding with explicit repo artifacts:

- Time to first successful doctor run.
- Time to first verified ticket.
- Number of friction entries opened and closed.
- Number of repeated friction entries.
- Percentage of first tickets with a handoff.
- Maturity score trend over time.

Do not measure productivity by recording calls, scraping private chats, or ranking developers by question volume. The useful signal is whether the repo gets easier to enter.

## Definition of Done

An onboarding cycle is done when:

- The developer has run the doctor.
- The developer has shipped or cleanly handed off one first-ticket item.
- All discovered friction is logged.
- At least one onboarding artifact was improved.
- The maintainer has reviewed whether the maturity score changed.

That last artifact change matters. If the repo learns nothing from the person who just onboarded, the loop did not close.
