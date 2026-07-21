---
name: pssa-first-contribution
description: >-
  Guides a scoped first contribution to PSScriptAnalyzer: branch setup, PM scope
  doc, QA test plan, Pester test scaffolding, validation, and PR checklist. Use when
  the user mentions first contribution, contributor kit, onboarding, issue-2099,
  or pssa-first-contribution.
disable-model-invocation: true
---

# PSScriptAnalyzer First Contribution

## Before you start

Read the scoped task at `contributor-kit/tasks/<task-id>/TASK.md`. Do not invent requirements beyond that file and `.cursor/rules/`.

## Workflow

Copy this checklist and track progress:

```
Task Progress:
- [ ] Step 0: Generate PM scope doc and QA test plan
- [ ] Step 1: Baseline — confirm .\build.ps1 -Test is green
- [ ] Step 2: Create feature branch from task spec
- [ ] Step 3: Implement changes (only files listed in TASK.md)
- [ ] Step 4: Run targeted Pester, then full .\build.ps1 -Test
- [ ] Step 5: Generate PR checklist
```

### Step 0: Multi-audience artifacts (before coding)

Using templates in `templates/`:

1. **PM** — Fill `issue-scope.md` from task acceptance criteria
2. **QA** — Fill `test-plan.md` with positive/negative cases and validation commands

Show both to the user before writing code.

### Step 1: Baseline

```powershell
.\build.ps1
.\build.ps1 -Test
```

If tests fail on a clean branch, stop and report — do not proceed with edits.

### Step 2: Branch

Use the branch name from TASK.md. Pattern: `#<issue>-<short-description>`

```powershell
git checkout -b '#2099-extend-filter-keyword-tests'
```

### Step 3: Implement

Follow active rules:

- `pssa-pester-tests.mdc` for test files
- `pssa-rule-conventions.mdc` for C# rules (if task requires)
- `pssa-docs-conventions.mdc` for docs (if task requires)

Stay within the **Files you may edit** list in TASK.md.

### Step 4: Validate

```powershell
# Fast loop — single test file
Invoke-Pester -Path .\Tests\Rules\<RuleName>.tests.ps1 -CI

# Full gate
.\build.ps1 -Test
```

Fix failures before proceeding. Do not weaken assertions to make tests pass.

### Step 5: PR checklist

Fill `pr-checklist.md` template and present to user.

## Reference

For file map and conventions, see [reference.md](reference.md).

## Boundaries

- Do not fetch external repos or blog posts for patterns
- Do not modify files outside TASK.md scope
- Do not install Pester 6 — use 5.7.1
- Do not skip baseline or final `.\build.ps1 -Test`
