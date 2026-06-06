# Minimal Target Repo

This folder is a tiny fake repo used to try Dev Onboarding Loops without touching a real codebase.

Run from the project root:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1 -Root .\examples\minimal-target
```

Expected result: the doctor should find a README, package manifest, env example, and onboarding docs. Some optional checks may still report info or warnings depending on your machine.
