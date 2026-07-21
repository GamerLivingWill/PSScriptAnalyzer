# Scope Document

| Field | Value |
|-------|-------|
| **Task** | {{TASK_ID}} |
| **Issue** | {{ISSUE_URL}} |
| **Contributor** | {{CONTRIBUTOR}} |
| **Target branch** | `demo/contributor-kit` |

## Problem statement

{{PROBLEM_STATEMENT}}

## In scope

{{IN_SCOPE_ITEMS}}

## Out of scope

{{OUT_OF_SCOPE_ITEMS}}

## Acceptance criteria

{{ACCEPTANCE_CRITERIA_CHECKLIST}}

## Definition of done

- All acceptance criteria checked
- `.\build.ps1 -Test` passes
- PR opened with issue link and test summary

## Risks / dependencies

| Risk | Mitigation |
|------|------------|
| Pester version mismatch | Pin 5.7.1 locally and in CI |
| Build required before test | Run `.\build.ps1` before `-Test` |

## Stakeholder sign-off

| Role | Name | Status |
|------|------|--------|
| PM | | Pending |
| Engineering lead | | Pending |
