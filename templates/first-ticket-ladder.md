# First-Ticket Ladder

Use this to assign safe, useful starter work.

## Tier 1: Read-Only Verification

Good for day one.

| Ticket | Verification | Done When |
|---|---|---|
| Run onboarding doctor and log drift | Doctor exits and report is saved | Friction entry created for each real issue |
| Verify docs match commands | Commands checked against package manifests | Stale command PR or issue created |
| Map one subsystem | Short subsystem map written | Owner reviews and accepts |

## Tier 2: Low-Risk Code or Content

Good after local setup works.

| Ticket | Verification | Done When |
|---|---|---|
| Fix typo or copy in one UI/page/doc | Existing lint or preview | PR merged or handed off |
| Add one missing doc link | Link check or manual click | Link works from `START_HERE.md` |
| Improve one error message | Unit test or manual reproduction | Failure is clearer |

## Tier 3: Small Functional Change

Good after one successful handoff.

| Ticket | Verification | Done When |
|---|---|---|
| Add one field to a non-critical UI | Build and smoke test | Field appears and saves |
| Add one doctor check | Doctor fails/passes correctly | Check documented |
| Add one small test | Test command passes | Test covers the behavior |

## Assignment Rule

Pick the lowest tier that still produces real value.

Do not assign first tickets that require production deploys, credential debugging, schema migrations, or cross-repo coordination.
