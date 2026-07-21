# Test Plan

| Field | Value |
|-------|-------|
| **Task** | {{TASK_ID}} |
| **Rule under test** | {{RULE_ID}} |
| **Test file** | {{TEST_FILE_PATH}} |

## Test strategy

Extension of existing Pester coverage. No new rule logic unless a failing test exposes a bug.

## Test cases

### Positive (must flag violations)

| ID | Input | Expected count | Expected severity |
|----|-------|----------------|-------------------|
| TC-01 | {{POSITIVE_CASE_1}} | 1 | Warning |
| TC-02 | {{POSITIVE_CASE_2}} | 1 | Warning |

### Negative (must not flag)

| ID | Input | Expected count |
|----|-------|----------------|
| TC-N01 | Safe function name | 0 |
| TC-N02 | Substring-like name (not exact reserved word) | 0 |

## Validation commands

```powershell
# Targeted (developer loop)
Invoke-Pester -Path {{TEST_FILE_PATH}} -CI

# Full regression gate
.\build.ps1 -Test
```

## CI artifact

`contributor-gate.yml` uploads `testResults.xml` on PR for QA review.

## Sign-off

| Role | Verdict | Date |
|------|---------|------|
| QA | | |
| Dev | | |
