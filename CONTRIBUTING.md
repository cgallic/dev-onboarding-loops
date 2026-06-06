# Contributing

Contributions should make onboarding more concrete, more checkable, or more self-repairing.

## Good Contributions

- New doctor checks with clear remediation.
- Better templates.
- Real-world anonymized examples.
- Drift detection scripts.
- CI recipes.
- Local-first memory/event patterns.
- Documentation that helps teams adopt the loop.

## Avoid

- Hosted-only assumptions.
- Telemetry by default.
- Uploading private transcripts.
- Large frameworks for small checks.
- Vague productivity scoring.

## Development

Run the doctor against this repo:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1
```

Check Markdown manually for now. Keep files plain and portable.

## Pull Request Checklist

- [ ] The change improves an artifact, check, or loop.
- [ ] The change works without cloud services by default.
- [ ] The change does not introduce private data collection.
- [ ] The docs explain how a team uses the change.
- [ ] Any new script has a clear failure mode and remediation.
