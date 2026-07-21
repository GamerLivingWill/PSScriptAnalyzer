# PSScriptAnalyzer Contributor Kit

Onboarding kit for new engineers contributing to [PSScriptAnalyzer](https://github.com/PowerShell/PSScriptAnalyzer). Encodes team conventions in Cursor rules, a guided first-contribution skill, local guardrail hooks, and CI that mirror each other.

## Prerequisites

| Tool | Version | Notes |
|------|---------|-------|
| PowerShell | 5.1+ (7+ recommended) | Windows PowerShell works for local dev |
| .NET SDK | 8.x | Required by `global.json` |
| Pester | **5.7.1** | Do not use Pester 6 — breaks test discovery |
| Git | 2.x | |

```powershell
# One-time setup (from repo root)
.\build.ps1          # build module + docs
.\build.ps1 -Test     # run full Pester suite (~2 min)
```

## Quick start

1. Open this repo in Cursor.
2. Read the scoped task: [`tasks/issue-2099-reserved-words/TASK.md`](tasks/issue-2099-reserved-words/TASK.md)
3. In Agent chat, invoke the skill: **`pssa-first-contribution`**
4. Prompt: *"Start first contribution for task issue-2099-reserved-words"*

The skill generates PM/QA artifacts first, then scaffolds code and tests.

## What's in the kit

| Path | Purpose |
|------|---------|
| `.cursor/rules/` | Convention rules (C# rules, Pester tests, docs) |
| `.cursor/skills/pssa-first-contribution/` | Guided SDLC workflow |
| `.cursor/hooks/` | Local guardrails (Pester on test edit, shell allowlist) |
| `.github/workflows/contributor-gate.yml` | CI gate matching local hooks |
| `contributor-kit/tasks/` | Scoped first-contribution assignments |
| `contributor-kit/DEMO-SCRIPT.md` | 45-minute interview walkthrough |

## Adding a new scoped task

1. Create `contributor-kit/tasks/<task-id>/TASK.md` with acceptance criteria.
2. Link to a GitHub issue (or internal ticket).
3. List exact files the contributor should touch.
4. No code changes outside those paths without explicit approval.

## Boundaries

The agent must **not** pull conventions from outside:

- `contributor-kit/`
- `.cursor/`
- Upstream `docs/Rules/`, `Tests/Rules/`, `Rules/`
- Official docs: [PSScriptAnalyzer rules](https://learn.microsoft.com/powershell/utility-modules/psscriptanalyzer/rules/readme)

Do not copy patterns from unrelated repos or blog posts unless listed in the task.
