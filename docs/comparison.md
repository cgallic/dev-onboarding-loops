# Comparison: Local Onboarding Loops vs. Transcript Analytics

This project is not trying to infer developer productivity from private AI transcripts.

It is trying to make onboarding operationally better.

## Different Question

Transcript analytics asks:

> What are developers doing with AI tools?

Dev Onboarding Loops asks:

> Can a new developer become useful in this repo without private hand-holding?

That second question is more actionable.

## Different Unit of Value

| Approach | Unit of Analysis | Output |
|---|---|---|
| Transcript analytics | Sessions and prompts | Summaries, metrics, behavioral patterns |
| Dev Onboarding Loops | Repo setup and workflow friction | Docs, scripts, first tickets, repair queue |

## Different Privacy Posture

Transcript analytics often wants:

- Editor transcripts.
- Agent logs.
- Prompt history.
- Conversation excerpts.
- Cloud processing.

Dev Onboarding Loops starts with:

- Repo manifests.
- Local doctor reports.
- Explicit handoffs.
- Human-reviewed friction.
- Local generated artifacts.

Teams can add transcript ingestion later if they choose, but it is not required.

## Different Incentive

Analytics can drift toward surveillance.

Onboarding loops drift toward repair:

- Missing command? Patch it.
- Stale doc? Delete or update it.
- Confusing setup? Add a check.
- Repeated blocker? Promote it into `START_HERE.md`.
- Bad first ticket? Replace it.

The point is to make the system kinder and sharper for the next person.

## Where Analytics Can Help

Transcript and session logs can be useful when treated as evidence, not authority.

Good uses:

- Find repeated setup blockers.
- Extract commands people actually ran.
- Discover undocumented workflows.
- Identify docs that agents repeatedly search for.

Bad uses:

- Rank developers by prompt volume.
- Treat agent guesses as ground truth.
- Upload private context by default.
- Generate broad dashboards with no repair path.

## The Standard

If an insight does not produce one of the following, it is probably theater:

- A doc patch.
- A script patch.
- A better first ticket.
- A clearer handoff.
- A removed stale instruction.
- A decision that a real complexity should remain.
