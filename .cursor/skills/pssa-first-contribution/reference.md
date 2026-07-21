# PSScriptAnalyzer Repository Map

## Key paths

| Path | Purpose |
|------|---------|
| `Rules/` | C# built-in rule implementations (`IScriptRule`) |
| `Rules/Strings.resx` | Localized rule names, descriptions, error messages |
| `Tests/Rules/` | Pester tests per rule (`<RuleName>.tests.ps1`) |
| `Tests/Engine/` | Engine/integration tests |
| `Tests/Documentation/` | Doc build validation |
| `docs/Rules/` | Rule markdown docs + README table |
| `build.ps1` | Build and test entry point |
| `build.psm1` | Build logic (do not edit for contributions) |
| `out/PSScriptAnalyzer/<version>/` | Built module output |

## Build commands

```powershell
.\build.ps1              # Build for current PS version
.\build.ps1 -PSVersion 7 # Build for PS 7 (net8)
.\build.ps1 -All         # Build PS 5 + 7
.\build.ps1 -Test        # Run full Pester suite (requires prior build)
.\build.ps1 -Clean       # Remove out/ directory
```

## Test invocation pattern

Most rule tests use inline script definitions:

```powershell
$violations = Invoke-ScriptAnalyzer -ScriptDefinition $scriptDefinition -IncludeRule @($ruleName)
```

## Pester version

CI and local hooks expect **Pester 5.7.1**. Install:

```powershell
Install-Module Pester -RequiredVersion 5.7.1 -Force -Scope CurrentUser -SkipPublisherCheck
```

## Contribution checklist (all rule changes)

- [ ] C# rule in `Rules/` (if new rule)
- [ ] Strings.resx entries (if new rule)
- [ ] Pester tests in `Tests/Rules/`
- [ ] Doc entry in `docs/Rules/README.md` (if new rule)
- [ ] Doc file `docs/Rules/<RuleName>.md` (if new rule)
- [ ] `.\build.ps1 -Test` green

Test-only tasks skip C# and docs steps.

## Issue #2099 quick reference

- Rule class: `AvoidReservedWordsAsFunctionNames`
- Rule ID: `PSAvoidReservedWordsAsFunctionNames`
- Test file: `Tests/Rules/AvoidReservedWordsAsFunctionNames.tests.ps1`
- Task: extend tests for `filter` keyword declarations with reserved-word names
