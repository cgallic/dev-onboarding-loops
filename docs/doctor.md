# Onboarding Doctor

`scripts/doctor.ps1` is a local, zero-dependency PowerShell checker for repository onboarding. It verifies that the tools, files, directories, manifests, environment examples, and setup commands a new developer needs are present and working.

The doctor works on Windows with built-in PowerShell commands only. It writes JSON and Markdown reports to `.onboarding-runs/` by default.

## Run It

From the target repository:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1
```

Run it against another repository:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1 -Root E:\Dev2\your-repo
```

Use a custom config:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1 -ConfigPath .\onboarding-config.json
```

Skip configured command execution while still checking tools, paths, manifests, and env examples:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\doctor.ps1 -SkipCommandChecks
```

## Configuration

Copy `templates/onboarding-config.example.json` into the target repository as `onboarding-config.json`, then edit it for that repo.

```powershell
Copy-Item .\templates\onboarding-config.example.json .\onboarding-config.json
```

If no config is found, the doctor uses built-in defaults for common onboarding files and tools. A config file replaces those defaults, so include every expected tool, path, command, and ignore entry you care about.

## Expected Tools

Use `expectedTools` for command line programs a developer should have on `PATH`.

```json
{
  "expectedTools": [
    {
      "name": "git",
      "required": true,
      "description": "Version control command line client.",
      "installHint": "Install Git for Windows."
    }
  ]
}
```

`required: true` turns a missing tool into a failing check. `required: false` reports a warning instead.

## Expected Paths

Use `expectedPaths` for files and directories that should exist in the repo.

```json
{
  "expectedPaths": [
    {
      "path": "START_HERE.md",
      "type": "file",
      "required": true,
      "description": "Single entry point for new developers.",
      "remediation": "Add START_HERE.md or point this check at the real entry document."
    },
    {
      "path": "docs/onboarding",
      "type": "directory",
      "required": false,
      "description": "Onboarding notes, handoffs, and friction logs live here.",
      "remediation": "Create it if this repo uses onboarding loops."
    }
  ]
}
```

Supported `type` values are `file`, `directory`, and `any`.

## Expected Commands

Use `expectedCommands` for fast setup or verification commands. Commands run through `cmd.exe` from the configured working directory.

```json
{
  "defaultCommandTimeoutSeconds": 120,
  "expectedCommands": [
    {
      "name": "install-check",
      "command": "npm --version",
      "workingDirectory": ".",
      "required": true,
      "timeoutSeconds": 30,
      "remediation": "Install Node.js or update the repo setup docs."
    }
  ]
}
```

Keep doctor commands deterministic and reasonably quick. Prefer commands that prove the environment is ready, such as version checks, dependency install dry runs, lint checks, or targeted smoke tests. Use `-SkipCommandChecks` when you want a read-only pass over the repo.

## Ignored Directories

Use `ignoredDirectories` to keep recursive scans out of generated, vendored, or expensive folders.

```json
{
  "ignoredDirectories": [
    ".git",
    ".onboarding-runs",
    "node_modules",
    ".next",
    "dist",
    "build",
    "coverage"
  ]
}
```

Entries can be directory names, such as `node_modules`, or repo-relative paths, such as `apps/web/.next`. The doctor applies ignores when scanning for `package.json` and environment example files.

## Package And Env Checks

`packageJson` controls recursive `package.json` discovery and optional script expectations.

```json
{
  "packageJson": {
    "enabled": true,
    "required": false,
    "maxFiles": 25,
    "expectedScripts": ["build", "test"]
  }
}
```

`envExamples` controls discovery of environment example files.

```json
{
  "envExamples": {
    "enabled": true,
    "required": false,
    "maxFiles": 25,
    "names": [".env.example", ".env.local.example", "example.env"]
  }
}
```

Set `required` to `true` when the repo cannot be onboarded without that artifact.

## Reports

Each run writes:

- `YYYYMMDD-HHmmss-doctor.json`
- `YYYYMMDD-HHmmss-doctor.md`

The script exits with code `1` if any check has `fail` status. Warnings do not fail the process.
