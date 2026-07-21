# Task: Extend reserved-word function name test coverage

| Field | Value |
|-------|-------|
| **Issue** | [PowerShell/PSScriptAnalyzer#2099](https://github.com/PowerShell/PSScriptAnalyzer/issues/2099) |
| **Rule** | `PSAvoidReservedWordsAsFunctionNames` |
| **Branch** | `#2099-extend-filter-keyword-tests` |
| **Type** | Test extension (Pester only) |
| **Difficulty** | Good first contribution |

## Background

Issue #2099 reported that PowerShell allows functions named after reserved words (e.g. `function function { }`). The rule and baseline tests were merged in PR #2128.

Existing tests cover `function` declarations (including scoped forms like `function global:process { }`). They do **not** cover the **`filter` keyword** form — e.g. `filter while { 1 }` — which the rule already flags but has no dedicated Pester coverage.

## Goal

Add a new Pester `Context` to the existing test file. **Do not** modify the C# rule unless tests prove a bug.

## Acceptance criteria

- [ ] Branch created from `demo/contributor-kit` with naming pattern above
- [ ] `.\build.ps1 -Test` passes before any edits (baseline green)
- [ ] New context added to `Tests/Rules/AvoidReservedWordsAsFunctionNames.tests.ps1`:
  - Title: `When filter functions use reserved words`
  - At least two `-TestCases` entries using `filter <reserved-word> { ... }` syntax
  - At least one negative case with a safe filter name (e.g. `filter Get-Stuff { 1 }`)
  - Each positive case asserts: count = 1, severity = `Warning`, rule name = `PSAvoidReservedWordsAsFunctionNames`
- [ ] Reserved-word list in tests stays in sync with comment in `Rules/AvoidReservedWordsAsFunctionNames.cs`
- [ ] No docs changes required (rule docs already cover the behavior)
- [ ] `.\build.ps1 -Test` passes after changes
- [ ] PR description links issue #2099 and summarizes test cases added

## Files you may edit

| File | Action |
|------|--------|
| `Tests/Rules/AvoidReservedWordsAsFunctionNames.tests.ps1` | Add new `Context` block |

## Files you must not edit

- `Rules/*.cs` (unless QA finds a failing test that exposes a rule bug — escalate first)
- Unrelated test files
- `docs/Rules/*` (not needed for this task)

## Test pattern reference

Verified against the built rule locally:

```powershell
Context 'When filter functions use reserved words' {
    It 'flags filter named "<_>" as a violation' -TestCases @('while', 'process') {
        $scriptDefinition = "filter $_ { 'test' }"
        $violations = Invoke-ScriptAnalyzer -ScriptDefinition $scriptDefinition -IncludeRule @($ruleName)

        $violations.Count | Should -Be 1
        $violations[0].Severity | Should -Be 'Warning'
        $violations[0].RuleName | Should -Be $ruleName
        $violations[0].Message | Should -Be "The reserved word '$_' was used as a function name. This should be avoided."
        $violations[0].Extent.Text | Should -Be $_
    }
}

Context 'When filter functions use safe names' {
    It 'does not flag filter Get-Stuff' {
        $scriptDefinition = "filter Get-Stuff { 'test' }"
        $violations = Invoke-ScriptAnalyzer -ScriptDefinition $scriptDefinition -IncludeRule @($ruleName)
        $violations.Count | Should -Be 0
    }
}
```

Note: `function filter:process { }` is **not** the same syntax — it does not produce violations. Use the `filter` keyword form.

## Validation commands

```powershell
# Targeted test (fast feedback)
Invoke-Pester -Path .\Tests\Rules\AvoidReservedWordsAsFunctionNames.tests.ps1 -CI

# Full gate (before PR)
.\build.ps1 -Test
```

## Out of scope

- New rule implementation
- Performance optimization
- Cross-platform CI matrix changes
