# Dev Onboarding Loops

Local-first developer onboarding that gets better every time someone gets stuck.

Dev Onboarding Loops is an open-source operating model for turning real onboarding pain into durable repo improvements. It is built for teams that need new developers and AI coding agents to become useful inside messy production codebases without uploading private transcripts, source history, customer context, or credentials into a hosted analytics product.

The project is deliberately small: repo-native docs, a checkable doctor script, first-ticket ladders, friction logs, handoffs, and review loops. The value comes from making onboarding failure observable at the point where it happens, then closing the loop in the same repository.

## Why This Beats Transcript Analytics

Transcript analytics products tell you what people talked about after onboarding already failed. They usually need meeting recordings, chat exports, support tickets, or private assistant traces. That creates privacy risk and still leaves the team with a pile of observations to convert into repo changes.

Dev Onboarding Loops starts closer to the work:

- The repo declares how setup, navigation, verification, and handoff should work.
- A local doctor checks the developer's machine and the repo's real shape.
- First tickets expose the smallest useful workflow, not a synthetic tutorial.
- Friction is logged as a backlog item with an owner and artifact to patch.
- The docs, scripts, and agent instructions improve before the next person arrives.

The result is not another dashboard. It is a repository that becomes easier to enter.

## What This Gives You

- A `START_HERE.md` structure for day-one orientation.
- A portable onboarding doctor for local setup checks.
- A first-ticket ladder for safe, useful starter work.
- A friction log that turns confusion into maintainable backlog.
- A maturity model for grading onboarding quality.
- Templates for `AGENTS.md`, handoffs, and onboarding reviews.
- A local-first practice that works for humans, contractors, agencies, and AI agents.

## Use Cases

Use this project when:

- A new engineer needs to ship a small change in a large repo during week one.
- A contractor needs narrow, safe context without broad production access.
- An agency inherits a client codebase with stale docs and unknown setup drift.
- A platform team wants each service to have a consistent onboarding shape.
- AI coding agents need repo-specific instructions, verification commands, and handoff rules.
- A team wants onboarding metrics without collecting private conversations.

This is not a course platform, HR checklist, LMS, or surveillance tool. It is a practical repo maintenance pattern.

## The Core Loop

Most onboarding fails because it is treated like a document. A better model is a loop:

```text
new developer tries setup
  -> doctor script checks reality
  -> first ticket exposes friction
  -> friction becomes a fix
  -> docs, scripts, and prompts update
  -> next developer starts ahead
```

The goal is not to write a beautiful wiki. The goal is to make a developer productive without private hand-holding.

## What "Productive" Means

A developer is productive when they can:

1. Identify the subsystem they should touch.
2. Run or verify it locally, in preview, or in staging.
3. Make a scoped change in the right place.
4. Prove the change with the accepted check.
5. Leave a handoff that improves the next run.

## Adoption Path

Start with the smallest loop that changes behavior.

### Day 0: Install the Pattern

Copy the templates into a target repo:

```powershell
New-Item -ItemType Directory -Force .\your-repo\docs\onboarding
New-Item -ItemType Directory -Force .\your-repo\scripts\onboarding
Copy-Item .\templates\START_HERE.md .\your-repo\START_HERE.md
Copy-Item .\templates\first-ticket-ladder.md .\your-repo\docs\onboarding\first-ticket-ladder.md
Copy-Item .\templates\friction-log.md .\your-repo\docs\onboarding\friction-log.md
Copy-Item .\templates\handoff.md .\your-repo\docs\onboarding\handoff.md
Copy-Item .\templates\AGENTS.md .\your-repo\AGENTS.md
Copy-Item .\scripts\doctor.ps1 .\your-repo\scripts\onboarding\doctor.ps1
```

Run the doctor from the target repo:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\onboarding\doctor.ps1
```

### Week 1: Prove One Real Workflow

Pick one subsystem and write three first-ticket options:

- Tiny docs or copy fix with a verification step.
- Small test, fixture, or type cleanup.
- Low-risk UI, config, script, or observability improvement.

Require the developer to run the doctor, complete one ticket, and submit a short handoff. Log every blocked step.

### Month 1: Make It a Standard

Add onboarding gates to normal maintenance:

- Run the doctor after dependency, environment, or repo layout changes.
- Review the friction log weekly until entries close.
- Patch `START_HERE.md` and `AGENTS.md` whenever a workflow changes.
- Grade the repo with `docs/maturity-model.md` once per month.

## Local-First and Privacy-Preserving

Onboarding context includes secrets, architecture gaps, private clients, messy branches, failing scripts, and half-built workflows. Teams should be able to learn from that without exporting sensitive transcripts or source history.

This project favors:

- Local scans over hosted ingestion.
- Explicit checks over vague "AI insights."
- Small repo artifacts over dashboards.
- Handoffs and friction logs over surveillance.
- Self-repairing docs over static onboarding packets.
- Human-readable files that can be reviewed like code.

## Repository Layout

```text
docs/
  practice.md              The full onboarding loop model
  maturity-model.md        How to grade a repo's onboarding system
  recursive-loops.md       Operating cadence and feedback loops
  research-and-comps.md    Research and competitive landscape
  doctor.md                Doctor configuration
  ci-and-github-action.md  CI and command drift checks
templates/
  START_HERE.md            First file a new developer reads
  AGENTS.md                Agent/developer collaboration contract
  first-ticket-ladder.md   Safe starter work by subsystem
  friction-log.md          Template for setup and workflow friction
  handoff.md               Short handoff template
scripts/
  doctor.ps1               Portable onboarding doctor prototype
  markdown-command-scan.ps1 Extract fenced commands without running them
examples/
  large-monorepo-audit.md  Example audit from a large, real-world repo
```

## Contributing

Good contributions make onboarding more checkable, more local, or easier to adopt in real repos.

Useful changes include:

- New doctor checks for common stacks.
- Better first-ticket ladder examples.
- Maturity model refinements.
- Privacy-preserving measurement patterns.
- Example audits from real or realistic repositories.
- Templates that reduce hand-holding without hiding risk.

Avoid changes that require hosted ingestion, private transcript collection, opaque scoring, or centralized dashboards as the default path.

## License

MIT.


---

*Built and maintained by [Connor Gallic](https://pr.linkedin.com/in/cgallic) — connect on LinkedIn.*
