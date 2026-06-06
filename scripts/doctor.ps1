param(
    [string]$Root = (Get-Location).Path,
    [string]$OutDir = ".onboarding-runs",
    [string]$ConfigPath = "onboarding-config.json",
    [switch]$SkipCommandChecks
)

$ErrorActionPreference = "Stop"

function New-Check {
    param(
        [string]$Name,
        [string]$Status,
        [string]$Detail = "",
        [string]$Remediation = "",
        [string]$Category = "general"
    )

    [ordered]@{
        name = $Name
        category = $Category
        status = $Status
        detail = $Detail
        remediation = $Remediation
    }
}

function Get-ConfigValue {
    param(
        [object]$Object,
        [string]$Name,
        [object]$Default = $null
    )

    if ($null -eq $Object) {
        return $Default
    }

    $property = $Object.PSObject.Properties[$Name]
    if ($null -eq $property) {
        return $Default
    }

    return $property.Value
}

function Get-BoolValue {
    param(
        [object]$Object,
        [string]$Name,
        [bool]$Default
    )

    $value = Get-ConfigValue $Object $Name $Default
    if ($null -eq $value) {
        return $Default
    }

    if ($value -is [bool]) {
        return $value
    }

    return [System.Convert]::ToBoolean($value)
}

function Get-StringArray {
    param([object]$Value)

    if ($null -eq $Value) {
        return @()
    }

    if ($Value -is [string]) {
        return @($Value)
    }

    return @($Value)
}

function Join-RootPath {
    param(
        [string]$BasePath,
        [string]$Path
    )

    if ([string]::IsNullOrWhiteSpace($Path)) {
        return $BasePath
    }

    if ([System.IO.Path]::IsPathRooted($Path)) {
        return $Path
    }

    return (Join-Path $BasePath $Path)
}

function Normalize-RepoPath {
    param([string]$Path)

    if ([string]::IsNullOrWhiteSpace($Path)) {
        return ""
    }

    $normalized = $Path -replace "\\", "/"
    $normalized = $normalized.Trim()
    while ($normalized.StartsWith("./")) {
        $normalized = $normalized.Substring(2)
    }
    return $normalized.Trim("/")
}

function Get-RelativePath {
    param(
        [string]$BasePath,
        [string]$FullPath
    )

    $baseFull = [System.IO.Path]::GetFullPath($BasePath).TrimEnd("\", "/")
    $candidate = [System.IO.Path]::GetFullPath($FullPath)

    if ($candidate.StartsWith($baseFull, [System.StringComparison]::OrdinalIgnoreCase)) {
        $relative = $candidate.Substring($baseFull.Length).TrimStart("\", "/")
        if ([string]::IsNullOrWhiteSpace($relative)) {
            return "."
        }
        return ($relative -replace "\\", "/")
    }

    return $candidate
}

function Test-IgnoredPath {
    param(
        [string]$FullPath,
        [string]$BasePath,
        [string[]]$IgnoredDirectories
    )

    $relative = Normalize-RepoPath (Get-RelativePath $BasePath $FullPath)
    if ([string]::IsNullOrWhiteSpace($relative) -or $relative -eq ".") {
        return $false
    }

    $segments = @($relative -split "/")
    foreach ($ignored in $IgnoredDirectories) {
        $ignoredPath = Normalize-RepoPath $ignored
        if ([string]::IsNullOrWhiteSpace($ignoredPath)) {
            continue
        }

        if ($relative.Equals($ignoredPath, [System.StringComparison]::OrdinalIgnoreCase)) {
            return $true
        }

        if ($relative.StartsWith("$ignoredPath/", [System.StringComparison]::OrdinalIgnoreCase)) {
            return $true
        }

        if ($ignoredPath.IndexOf("/") -lt 0) {
            foreach ($segment in $segments) {
                if ($segment.Equals($ignoredPath, [System.StringComparison]::OrdinalIgnoreCase)) {
                    return $true
                }
            }
        }
    }

    return $false
}

function Get-DefaultConfig {
    [pscustomobject]@{
        ignoredDirectories = @(
            ".git",
            ".onboarding-runs",
            "node_modules",
            ".next",
            "dist",
            "build",
            "coverage",
            "vendor",
            "__pycache__"
        )
        expectedTools = @(
            [pscustomobject]@{
                name = "git"
                required = $true
                description = "Version control command line client."
                installHint = "Install Git for Windows or make sure git.exe is on PATH."
            },
            [pscustomobject]@{
                name = "node"
                required = $false
                description = "JavaScript runtime used by many web projects."
                installHint = "Install Node.js if this repo has a JavaScript app."
            },
            [pscustomobject]@{
                name = "npm"
                required = $false
                description = "Default Node package manager."
                installHint = "Install Node.js or document the package manager this repo uses."
            },
            [pscustomobject]@{
                name = "python"
                required = $false
                description = "Python runtime used by many automation scripts."
                installHint = "Install Python or document why Python is not needed."
            }
        )
        expectedPaths = @(
            [pscustomobject]@{
                path = "START_HERE.md"
                type = "file"
                required = $true
                description = "Single entry point for new developers."
                remediation = "Add START_HERE.md or point ConfigPath expectedPaths at the real entry document."
            },
            [pscustomobject]@{
                path = "AGENTS.md"
                type = "file"
                required = $false
                description = "Agent and developer collaboration contract."
                remediation = "Add AGENTS.md if agents work in this repo."
            },
            [pscustomobject]@{
                path = "README.md"
                type = "file"
                required = $false
                description = "Public or project overview."
                remediation = "Add README.md or document the canonical overview file."
            },
            [pscustomobject]@{
                path = ".gitignore"
                type = "file"
                required = $true
                description = "Prevents secrets and generated files from being committed."
                remediation = "Add .gitignore with generated files, local env files, and run outputs."
            }
        )
        expectedCommands = @()
        packageJson = [pscustomobject]@{
            enabled = $true
            required = $false
            maxFiles = 25
            expectedScripts = @()
        }
        envExamples = [pscustomobject]@{
            enabled = $true
            required = $false
            maxFiles = 25
            names = @(".env.example", ".env.local.example", "example.env")
        }
    }
}

function Read-Config {
    param(
        [string]$BasePath,
        [string]$Path
    )

    $resolvedConfigPath = Join-RootPath $BasePath $Path
    if (-not (Test-Path -LiteralPath $resolvedConfigPath -PathType Leaf)) {
        return [pscustomobject]@{
            config = Get-DefaultConfig
            path = $resolvedConfigPath
            loaded = $false
            error = ""
        }
    }

    try {
        $config = Get-Content -LiteralPath $resolvedConfigPath -Raw | ConvertFrom-Json
        return [pscustomobject]@{
            config = $config
            path = $resolvedConfigPath
            loaded = $true
            error = ""
        }
    }
    catch {
        return [pscustomobject]@{
            config = Get-DefaultConfig
            path = $resolvedConfigPath
            loaded = $false
            error = $_.Exception.Message
        }
    }
}

function Test-CommandAvailable {
    param([object]$Tool)

    $name = Get-ConfigValue $Tool "name" ""
    if ([string]::IsNullOrWhiteSpace($name)) {
        return New-Check "tool:<missing-name>" "warn" "Tool entry has no name." "Add a name to the expectedTools entry." "tool"
    }

    $required = Get-BoolValue $Tool "required" $true
    $installHint = Get-ConfigValue $Tool "installHint" "Install $name or remove it from expectedTools."
    $description = Get-ConfigValue $Tool "description" ""

    $cmd = Get-Command $name -ErrorAction SilentlyContinue
    if ($null -eq $cmd) {
        $status = "warn"
        if ($required) {
            $status = "fail"
        }
        return New-Check "tool:$name" $status "$name was not found on PATH. $description" $installHint "tool"
    }

    return New-Check "tool:$name" "pass" "$($cmd.Source) $description" "" "tool"
}

function Test-ExpectedPath {
    param(
        [object]$ExpectedPath,
        [string]$BasePath
    )

    $relativePath = Get-ConfigValue $ExpectedPath "path" ""
    if ([string]::IsNullOrWhiteSpace($relativePath)) {
        return New-Check "path:<missing-path>" "warn" "Path entry has no path." "Add a path to the expectedPaths entry." "path"
    }

    $type = (Get-ConfigValue $ExpectedPath "type" "any").ToString().ToLowerInvariant()
    $required = Get-BoolValue $ExpectedPath "required" $true
    $description = Get-ConfigValue $ExpectedPath "description" ""
    $remediation = Get-ConfigValue $ExpectedPath "remediation" "Add $relativePath or remove it from expectedPaths."
    $fullPath = Join-RootPath $BasePath $relativePath

    $exists = $false
    if ($type -eq "file") {
        $exists = Test-Path -LiteralPath $fullPath -PathType Leaf
    }
    elseif ($type -eq "directory" -or $type -eq "dir") {
        $exists = Test-Path -LiteralPath $fullPath -PathType Container
    }
    else {
        $exists = Test-Path -LiteralPath $fullPath
        $type = "any"
    }

    if ($exists) {
        return New-Check "path:$relativePath" "pass" "$type exists. $description" "" "path"
    }

    $status = "warn"
    if ($required) {
        $status = "fail"
    }

    return New-Check "path:$relativePath" $status "$type is missing. $description" $remediation "path"
}

function Get-PackageScripts {
    param([string]$PackagePath)

    try {
        $json = Get-Content -LiteralPath $PackagePath -Raw | ConvertFrom-Json
        if ($null -eq $json.scripts) {
            return @()
        }
        return @($json.scripts.PSObject.Properties.Name)
    }
    catch {
        return @()
    }
}

function Invoke-ConfiguredCommand {
    param(
        [object]$CommandConfig,
        [string]$BasePath,
        [int]$DefaultTimeoutSeconds,
        [bool]$SkipChecks
    )

    $name = Get-ConfigValue $CommandConfig "name" ""
    $command = Get-ConfigValue $CommandConfig "command" ""

    if ([string]::IsNullOrWhiteSpace($name)) {
        $name = $command
    }

    if ([string]::IsNullOrWhiteSpace($command)) {
        return New-Check "command:$name" "warn" "Command entry has no command string." "Add a command to the expectedCommands entry." "command"
    }

    $required = Get-BoolValue $CommandConfig "required" $true
    $workingDirectory = Join-RootPath $BasePath (Get-ConfigValue $CommandConfig "workingDirectory" ".")
    $timeoutSeconds = [int](Get-ConfigValue $CommandConfig "timeoutSeconds" $DefaultTimeoutSeconds)
    $remediation = Get-ConfigValue $CommandConfig "remediation" "Fix the command or update expectedCommands if it is no longer valid."

    if ($SkipChecks) {
        return New-Check "command:$name" "info" "Skipped by -SkipCommandChecks. Command: $command" "" "command"
    }

    if (-not (Test-Path -LiteralPath $workingDirectory -PathType Container)) {
        $status = "warn"
        if ($required) {
            $status = "fail"
        }
        return New-Check "command:$name" $status "Working directory does not exist: $workingDirectory" "Create the directory or update workingDirectory." "command"
    }

    try {
        $comspec = $env:ComSpec
        if ([string]::IsNullOrWhiteSpace($comspec)) {
            $comspec = "cmd.exe"
        }

        $job = Start-Job -ScriptBlock {
            param($ComspecPath, $CommandText, $WorkingDirectoryPath)

            Set-Location -LiteralPath $WorkingDirectoryPath
            $output = & $ComspecPath /d /s /c $CommandText 2>&1
            $exit = $LASTEXITCODE
            if ($null -eq $exit) {
                $exit = 0
            }

            [pscustomobject]@{
                ExitCode = [int]$exit
                Output = (($output | Out-String).Trim())
            }
        } -ArgumentList $comspec, $command, $workingDirectory

        $completed = Wait-Job -Job $job -Timeout $timeoutSeconds
        if (-not $completed) {
            try {
                Stop-Job -Job $job -Force
            }
            catch {
            }
            finally {
                Remove-Job -Job $job -Force -ErrorAction SilentlyContinue
            }

            $status = "warn"
            if ($required) {
                $status = "fail"
            }
            return New-Check "command:$name" $status "Timed out after $timeoutSeconds seconds. Command: $command" $remediation "command"
        }

        $result = Receive-Job -Job $job
        Remove-Job -Job $job -Force -ErrorAction SilentlyContinue

        $exitCode = 1
        $combined = ""
        if ($null -ne $result) {
            $exitCode = [int]$result.ExitCode
            $combined = [string]$result.Output
        }

        $combined = ($combined -replace "\s+", " ").Trim()
        if ($combined.Length -gt 300) {
            $combined = $combined.Substring(0, 300) + "..."
        }

        if ($exitCode -eq 0) {
            return New-Check "command:$name" "pass" "Exit 0. $combined" "" "command"
        }

        $failureStatus = "warn"
        if ($required) {
            $failureStatus = "fail"
        }
        return New-Check "command:$name" $failureStatus "Exit $exitCode. $combined" $remediation "command"
    }
    finally {
        if ($null -ne $job) {
            Remove-Job -Job $job -Force -ErrorAction SilentlyContinue
        }
    }
}

function Format-MarkdownCell {
    param([string]$Value)

    if ($null -eq $Value) {
        return ""
    }

    return (($Value -replace "\r?\n", " ") -replace "\|", "\|").Trim()
}

$resolvedRoot = Resolve-Path -LiteralPath $Root
$Root = $resolvedRoot.Path

$configResult = Read-Config $Root $ConfigPath
$config = $configResult.config
$ignoredDirectories = Get-StringArray (Get-ConfigValue $config "ignoredDirectories" @())
if ($ignoredDirectories.Count -eq 0) {
    $ignoredDirectories = Get-StringArray (Get-ConfigValue (Get-DefaultConfig) "ignoredDirectories" @())
}

$runDir = Join-RootPath $Root $OutDir
New-Item -ItemType Directory -Force -Path $runDir | Out-Null

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$checks = New-Object System.Collections.Generic.List[object]

$checks.Add((New-Check "root" "info" $Root "" "runtime"))
if ($configResult.loaded) {
    $checks.Add((New-Check "config" "pass" "Loaded $($configResult.path)." "" "runtime"))
}
elseif (-not [string]::IsNullOrWhiteSpace($configResult.error)) {
    $checks.Add((New-Check "config" "fail" "Could not parse $($configResult.path): $($configResult.error)" "Fix the JSON config or run with -ConfigPath pointing at a valid file." "runtime"))
}
else {
    $checks.Add((New-Check "config" "info" "No config found at $($configResult.path). Using built-in defaults." "Copy templates/onboarding-config.example.json to onboarding-config.json to customize checks." "runtime"))
}

$checks.Add((New-Check "ignore-directories" "info" ($ignoredDirectories -join ", ") "" "runtime"))

$tools = Get-StringArray (Get-ConfigValue $config "expectedTools" @())
foreach ($tool in $tools) {
    $checks.Add((Test-CommandAvailable $tool))
}

$paths = Get-StringArray (Get-ConfigValue $config "expectedPaths" @())
foreach ($path in $paths) {
    $checks.Add((Test-ExpectedPath $path $Root))
}

$packageConfig = Get-ConfigValue $config "packageJson" $null
if (Get-BoolValue $packageConfig "enabled" $true) {
    $maxPackages = [int](Get-ConfigValue $packageConfig "maxFiles" 25)
    $packageRequired = Get-BoolValue $packageConfig "required" $false
    $expectedScripts = Get-StringArray (Get-ConfigValue $packageConfig "expectedScripts" @())

    $packageFiles = @(Get-ChildItem -LiteralPath $Root -Recurse -File -Filter "package.json" -ErrorAction SilentlyContinue |
        Where-Object { -not (Test-IgnoredPath $_.FullName $Root $ignoredDirectories) } |
        Select-Object -First $maxPackages)

    if ($packageFiles.Count -eq 0) {
        $packageStatus = "info"
        if ($packageRequired) {
            $packageStatus = "fail"
        }
        $checks.Add((New-Check "manifests:package-json" $packageStatus "No package.json files found." "If this is a JavaScript repo, add package.json or update ignoredDirectories." "manifest"))
    }
    else {
        foreach ($pkg in $packageFiles) {
            $relative = Get-RelativePath $Root $pkg.FullName
            $scripts = @(Get-PackageScripts $pkg.FullName)
            $missingScripts = @()
            foreach ($expectedScript in $expectedScripts) {
                if ($scripts -notcontains $expectedScript) {
                    $missingScripts += $expectedScript
                }
            }

            $detail = "scripts: "
            if ($scripts.Count -gt 0) {
                $detail += ($scripts -join ", ")
            }
            else {
                $detail += "none"
            }

            if ($missingScripts.Count -gt 0) {
                $checks.Add((New-Check "package:$relative" "warn" "$detail. Missing expected scripts: $($missingScripts -join ', ')." "Add the scripts or remove them from packageJson.expectedScripts." "manifest"))
            }
            elseif ($scripts.Count -eq 0) {
                $checks.Add((New-Check "package:$relative" "warn" "No scripts defined." "Add scripts or document the manual commands in expectedCommands." "manifest"))
            }
            else {
                $checks.Add((New-Check "package:$relative" "pass" $detail "" "manifest"))
            }
        }
    }
}
else {
    $checks.Add((New-Check "manifests:package-json" "info" "packageJson checks disabled by config." "" "manifest"))
}

$envConfig = Get-ConfigValue $config "envExamples" $null
if (Get-BoolValue $envConfig "enabled" $true) {
    $envNames = Get-StringArray (Get-ConfigValue $envConfig "names" @(".env.example", ".env.local.example", "example.env"))
    $maxEnvFiles = [int](Get-ConfigValue $envConfig "maxFiles" 25)
    $envRequired = Get-BoolValue $envConfig "required" $false

    $envExamples = @(Get-ChildItem -LiteralPath $Root -Recurse -File -ErrorAction SilentlyContinue |
        Where-Object {
            -not (Test-IgnoredPath $_.FullName $Root $ignoredDirectories) -and
            ($envNames -contains $_.Name)
        } |
        Select-Object -First $maxEnvFiles)

    if ($envExamples.Count -eq 0) {
        $envStatus = "warn"
        if ($envRequired) {
            $envStatus = "fail"
        }
        $checks.Add((New-Check "env:examples" $envStatus "No environment example files found. Expected names: $($envNames -join ', ')." "Add an env example or set envExamples.required to false." "env"))
    }
    else {
        foreach ($envFile in $envExamples) {
            $relative = Get-RelativePath $Root $envFile.FullName
            $checks.Add((New-Check "env:$relative" "pass" "Environment example found." "" "env"))
        }
    }
}
else {
    $checks.Add((New-Check "env:examples" "info" "envExamples checks disabled by config." "" "env"))
}

$commands = Get-StringArray (Get-ConfigValue $config "expectedCommands" @())
$defaultTimeout = [int](Get-ConfigValue $config "defaultCommandTimeoutSeconds" 120)
if ($commands.Count -eq 0) {
    $checks.Add((New-Check "commands" "info" "No expectedCommands configured." "Add fast verification commands to onboarding-config.json." "command"))
}
else {
    foreach ($commandConfig in $commands) {
        $checks.Add((Invoke-ConfiguredCommand $commandConfig $Root $defaultTimeout ([bool]$SkipCommandChecks)))
    }
}

$summary = [ordered]@{
    root = $Root
    config_path = $configResult.path
    config_loaded = $configResult.loaded
    generated_at = (Get-Date).ToString("o")
    totals = [ordered]@{
        pass = @($checks | Where-Object { $_.status -eq "pass" }).Count
        warn = @($checks | Where-Object { $_.status -eq "warn" }).Count
        fail = @($checks | Where-Object { $_.status -eq "fail" }).Count
        info = @($checks | Where-Object { $_.status -eq "info" }).Count
    }
    checks = $checks
}

$jsonPath = Join-Path $runDir "$timestamp-doctor.json"
$mdPath = Join-Path $runDir "$timestamp-doctor.md"

$summary | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $jsonPath -Encoding UTF8

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add("# Onboarding Doctor Report")
$lines.Add("")
$lines.Add("Root: ``$Root``")
$lines.Add("Config: ``$($summary.config_path)``")
$lines.Add("Config loaded: ``$($summary.config_loaded)``")
$lines.Add("Generated: $($summary.generated_at)")
$lines.Add("")
$lines.Add("## Totals")
$lines.Add("")
$lines.Add("| Status | Count |")
$lines.Add("|---|---:|")
$lines.Add("| pass | $($summary.totals.pass) |")
$lines.Add("| warn | $($summary.totals.warn) |")
$lines.Add("| fail | $($summary.totals.fail) |")
$lines.Add("| info | $($summary.totals.info) |")
$lines.Add("")
$lines.Add("## Checks")
$lines.Add("")
$lines.Add("| Status | Category | Check | Detail | Remediation |")
$lines.Add("|---|---|---|---|---|")

foreach ($check in $checks) {
    $detail = Format-MarkdownCell $check.detail
    $remediation = Format-MarkdownCell $check.remediation
    $lines.Add("| $($check.status) | $($check.category) | $($check.name) | $detail | $remediation |")
}

$lines | Set-Content -LiteralPath $mdPath -Encoding UTF8

Write-Host "Onboarding doctor complete."
Write-Host "JSON: $jsonPath"
Write-Host "Markdown: $mdPath"
Write-Host "Pass: $($summary.totals.pass) Warn: $($summary.totals.warn) Fail: $($summary.totals.fail) Info: $($summary.totals.info)"

if ($summary.totals.fail -gt 0) {
    exit 1
}
