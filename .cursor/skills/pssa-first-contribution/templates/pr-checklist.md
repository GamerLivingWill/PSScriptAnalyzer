# Pull Request Checklist

## Summary

{{ONE_LINE_SUMMARY}}

Fixes {{ISSUE_URL}}

## Changes

- {{CHANGE_1}}
- {{CHANGE_2}}

## Pre-submit checklist

- [ ] Branch name follows convention (`#<issue>-<description>`)
- [ ] Only files listed in TASK.md were modified
- [ ] `.\build.ps1` succeeded
- [ ] `.\build.ps1 -Test` succeeded (0 failed)
- [ ] Targeted Pester run succeeded for changed test file
- [ ] No Pester 6 syntax used
- [ ] PR description links issue and summarizes test cases

## Reviewer notes

{{NOTES_FOR_REVIEWER}}

## Multi-audience links

- PM scope: see attached `issue-scope.md`
- QA test plan: see attached `test-plan.md`
