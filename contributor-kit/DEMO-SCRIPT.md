# 45-Minute Demo Script — PSScriptAnalyzer Contributor Kit

> **Rehearsing?** Use the full speaking script: [REHEARSAL-SCRIPT.md](./REHEARSAL-SCRIPT.md)  
> This file is the day-of cheat sheet.

## Before the session

- [ ] Open `C:\Users\willa\Projects\PSScriptAnalyzer` in Cursor on branch `demo/contributor-kit`
- [ ] Confirm hooks loaded (Cursor Settings → Hooks)
- [ ] Run `.\build.ps1 -Test` once — know it passes (~2 min)
- [ ] Pester 5.7.1 installed (not 6.x)

---

## 0:00–0:05 — Problem framing

**Say:**

> A platform team owns PSScriptAnalyzer-style libraries. New engineers spend 2+ weeks reading before their first PR. Review churn is high because tests and docs are inconsistent.
>
> I prioritized **time-to-first-correct-PR** over generic AI chat. Everything else — full RAG, cloud agents — is phase 2.

**Show:** `contributor-kit/README.md` architecture table.

---

## 0:05–0:10 — Architecture

**Draw or show:**

```
PM/QA artifacts ← Skill (step 0)
       ↓
Rules (conventions) → Agent scaffolds code
       ↓
Hooks (local) ═══ CI (contributor-gate.yml)
```

**Key design choices:**

| Choice | Why |
|--------|-----|
| PSScriptAnalyzer | My PowerShell depth; meta fit for quality gates |
| Cursor rules/skills/hooks | Enforceable, version-controlled, team-owned |
| Scoped TASK.md | Bounded context — agent can't wander |
| Pester 5.7.1 pin | Upstream compatibility (Pester 6 breaks discovery) |

**Interview one-liner (checkpoint):**

> Rules teach, the skill sequences, hooks accelerate, CI guarantees. One kit, four enforcement points — not four separate tools.

**What I skipped:** Full codebase embedding, SDK automation in CI, auto-merge.

---

## 0:10–0:25 — Live demo

### Step 1: Invoke skill

In Agent chat:

> Start first contribution for task issue-2099-reserved-words

**Expect:** PM `issue-scope.md` + QA `test-plan.md` before any code.

### Step 2: Baseline

Watch agent run:

```powershell
.\build.ps1 -Test
```

### Step 3: Scaffold tests

Agent adds `Context 'When filter functions use reserved words'` to:

`Tests/Rules/AvoidReservedWordsAsFunctionNames.tests.ps1`

### Step 4: Intentional failure (optional drama)

Paste a bad assertion (`Should -Be 2` instead of `1`). Save file.

**Expect:** `afterFileEdit` hook runs Pester → reports failure in context.

Fix it live.

### Step 5: Full gate

```powershell
Invoke-Pester -Path .\Tests\Rules\AvoidReservedWordsAsFunctionNames.tests.ps1 -CI
.\build.ps1 -Test
```

---

## 0:25–0:35 — Multi-audience walkthrough

| Role | Show |
|------|------|
| **PM** | `templates/issue-scope.md` — acceptance criteria, out-of-scope |
| **QA** | `templates/test-plan.md` — TC-01/TC-02 matrix, validation commands |
| **DevOps** | `.cursor/hooks/block-unapproved-shell.ps1` + `contributor-gate.yml` — same gates, local + CI |
| **Engineer** | Rules + skill + hooks working together |

**Say:** One kit, four audiences — not four separate tools.

---

## 0:35–0:42 — Limitations (be honest)

- C# AST rules need human review for edge cases
- Hooks require Cursor; CI catches what hooks miss in other editors
- `build.ps1 -Test` requires prior build — easy to forget
- Upstream merge is out of scope; we prove **contributor readiness**
- Pester version pinning is fragile without CI enforcement

---

## 0:42–0:45 — Final-round tee-up

**Say:**

> Same artifact extends to a customer account: swap `contributor-kit/tasks/` for their scoped work items, add their CI secrets and module boundaries to hooks, PM template becomes their feature brief.

---

## Fallback if something breaks

| Failure | Recovery |
|---------|----------|
| Hook doesn't fire | Show manual `Invoke-Pester`; mention Hooks output channel |
| Build fails | Show pre-recorded green run; debug dotnet/Pester version |
| Agent drifts | Point at TASK.md "Files you may edit" — bounded context design |
| Pester 6 installed | `Install-Module Pester -RequiredVersion 5.7.1 -Force` |

---

## Interviewer questions to prep

1. **Why not Copilot instructions?** — Not repo-enforced; no CI parity.
2. **Why PSScriptAnalyzer not their internal lib?** — Handout stand-in; kit pattern ports directly.
3. **How does this evolve?** — Team adds tasks under `contributor-kit/tasks/`; rules update per convention change.
4. **Biggest risk?** — Stale rules. Mitigation: rules are small, one-concern files the team owns.
