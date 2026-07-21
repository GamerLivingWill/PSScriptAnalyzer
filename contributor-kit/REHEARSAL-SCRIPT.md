# Rehearsal Script — PSScriptAnalyzer Contributor Kit

Use this for solo timed run-throughs before the interview. Pair with the condensed [DEMO-SCRIPT.md](./DEMO-SCRIPT.md) for the day-of cheat sheet.

**Target duration:** 45 minutes  
**Rehearsal goal:** Say the words out loud, hit every checkpoint, finish with 3 minutes of buffer.

---

## Pre-flight (do once, not timed)

Run this checklist 30 minutes before rehearsal or the real session.

```powershell
cd C:\Users\willa\Projects\PSScriptAnalyzer
git checkout demo/contributor-kit
git pull
```

- [ ] Cursor open on `demo/contributor-kit` (not `#2099-extend-filter-keyword-tests`)
- [ ] Cursor **Settings → Hooks** — two hooks listed, no errors
- [ ] Pester 5.7.1: `Get-Module Pester -ListAvailable | Where-Object Version -lt 6`
- [ ] Baseline green: `.\build.ps1 -Test` (expect ~2 min, 2258+ passed)
- [ ] Fallback branch ready: `#2099-extend-filter-keyword-tests` has working implementation
- [ ] Timer app ready (phone or watch)
- [ ] This file open in second monitor or printed

**Fallback PR (if live demo breaks):**  
https://github.com/GamerLivingWill/PSScriptAnalyzer/tree/%232099-extend-filter-keyword-tests

---

## Rehearsal run sheet

| Segment | Target | Hard stop |
|---------|--------|-----------|
| A. Problem framing | 5 min | 5:00 |
| B. Architecture | 5 min | 10:00 |
| C. Live build | 15 min | 25:00 |
| D. Multi-audience | 10 min | 35:00 |
| E. Limitations | 7 min | 42:00 |
| F. Close + Q&A buffer | 3 min | 45:00 |

If you hit a **hard stop** and aren't done with that segment, use the **Pivot** line and move on.

---

## Segment A — Problem framing (0:00–5:00)

### Open Cursor to

`contributor-kit/README.md`

### Say (≈2 min)

> Thanks for having me. I want to walk through something I built for a scenario I think a lot of platform teams recognize.
>
> A customer has a large, convention-heavy internal library — lots of contributors, shared standards, review gates. New engineers take weeks to ramp because the knowledge is scattered: build scripts, test patterns, doc requirements, unwritten naming rules.
>
> The business pain isn't "help me write code faster once." It's **time-to-first-correct-PR** — and review churn because tests and docs aren't consistent.
>
> I chose to solve that path end-to-end: plan, scaffold, validate, and move toward production — not just the first commit.

### Say (≈2 min)

> I picked **PSScriptAnalyzer** as the stand-in because I have a PowerShell background and can defend the conventions live. It's also a nice meta fit: we're onboarding people to the tool that *catches* mistakes.
>
> What I prioritized: a bounded first-contribution workflow an engineer can run on day one.
>
> What I deliberately skipped for v1: full-repo RAG, cloud agents in CI, auto-merge. High cost, lower trust for a platform team that owns guardrails.

### Do

Scroll to the architecture table in `contributor-kit/README.md`. Point at rules / skill / hooks / CI row.

### Checkpoint ✓

You named the business problem, your library choice, and what you skipped.

### Pivot (if over 5:00)

> I'll show the architecture next — that's where the design choices become concrete.

---

## Segment B — Architecture (5:00–10:00)

### Open (tab through quickly)

1. `.cursor/rules/pssa-pester-tests.mdc`
2. `.cursor/skills/pssa-first-contribution/SKILL.md`
3. `.cursor/hooks.json`
4. `.github/workflows/contributor-gate.yml`

### Say (≈3 min)

> The design is a **Contributor Kit** layered on a fork. Four pieces, one workflow:
>
> **Rules** encode tribal knowledge — how Pester tests are structured, when docs are required, what C# rule patterns look like. Small files, one concern each, so the team can update them as conventions evolve.
>
> **Skill** is the guided workflow. It reads a scoped task file, generates PM and QA artifacts *before* any code, then walks through branch → implement → validate.
>
> **Hooks** enforce the same gates locally that **CI** enforces in GitHub Actions. Engineer gets fast feedback; DevOps gets auditable parity.
>
> The key constraint is **bounded context**. The agent reads `contributor-kit/tasks/` and `.cursor/rules/` — not the whole internet, not random repos.

### Draw or gesture (≈1 min)

```
PM scope doc ──┐
QA test plan ──┼── Skill (step 0, before code)
               ↓
         Rules → Agent scaffolds
               ↓
    Hooks (local) ═══ CI (contributor-gate.yml)
```

### Say (≈1 min)

> One thing I learned during rehearsal: **Pester version matters**. Upstream pins 5.7.1. Pester 6 breaks test discovery on two files. CI and the skill both call that out.
>
> **Rules teach, the skill sequences, hooks accelerate, CI guarantees. One kit, four enforcement points — not four separate tools.**

### Checkpoint ✓

Delivered the interview one-liner. Interviewer could explain rules vs skill vs hooks vs CI without you prompting.

### Pivot (if over 10:00)

> Let me run the workflow live — that's where this stops being architecture and starts being useful.

---

## Segment C — Live build (10:00–25:00)

This is the core. Stay on `demo/contributor-kit`.

### Step C1 — Show the scoped task (1 min)

**Open:** `contributor-kit/tasks/issue-2099-reserved-words/TASK.md`

### Say

> Every first contribution starts here. Scoped issue, acceptance criteria, explicit file boundaries. The agent can't wander into C# or docs for this task — it's test-only.

Point at **Files you may edit** vs **Files you must not edit**.

---

### Step C2 — Invoke the skill (2 min)

**Open:** Cursor Agent chat  
**Type exactly:**

```
@pssa-first-contribution Start first contribution for task issue-2099-reserved-words
```

*(If `@` skill picker doesn't appear, type:)*

```
Start first contribution for task issue-2099-reserved-words. Follow the pssa-first-contribution skill.
```

### Say while agent works

> Step zero is multi-audience: PM scope doc and QA test plan before any code. That's intentional — PM gets acceptance criteria, QA gets a test matrix, engineering gets a bounded implementation path.

### Expect agent to

1. Read `TASK.md`
2. Produce PM scope + QA test plan (from templates)
3. Run or propose `.\build.ps1 -Test` baseline
4. Create branch `#2099-extend-filter-keyword-tests`
5. Edit `Tests/Rules/AvoidReservedWordsAsFunctionNames.tests.ps1`

### If agent skips PM/QA artifacts — redirect

```
Stop. Generate issue-scope.md and test-plan.md from the skill templates before writing any code.
```

### Checkpoint ✓ (≈13:00)

PM + QA artifacts visible in chat before test file edits.

---

### Step C3 — Baseline (2 min)

**Confirm agent runs (or you run):**

```powershell
.\build.ps1 -Test
```

### Say

> Green baseline before edits. If this fails on a clean branch, we stop — we don't scaffold on a broken foundation.

**Expected:** 2258+ passed, 0 failed, ~2 minutes.

---

### Step C4 — Scaffold tests (5 min)

**File:** `Tests/Rules/AvoidReservedWordsAsFunctionNames.tests.ps1`

**Expected addition** — new `Describe` or `Context` blocks at end of file:

```powershell
Describe 'AvoidReservedWordsAsFunctionNames filter keyword' {
    Context 'When filter functions use reserved words' {
        It 'flags filter named "<_>" as a violation' -TestCases @('while', 'process') {
            $scriptDefinition = "filter $_ { 'test' }"
            $violations = Invoke-ScriptAnalyzer -ScriptDefinition $scriptDefinition -IncludeRule @($ruleName)
            $violations.Count | Should -Be 1
            $violations[0].Severity | Should -Be 'Warning'
            $violations[0].RuleName | Should -Be $ruleName
        }
    }

    Context 'When filter functions use safe names' {
        It 'does not flag filter Get-Stuff' {
            $scriptDefinition = "filter Get-Stuff { 'test' }"
            $violations = Invoke-ScriptAnalyzer -ScriptDefinition $scriptDefinition -IncludeRule @($ruleName)
            $violations.Count | Should -Be 0
        }
    }
}
```

### Say (teaching moment)

> During prep I almost tested `function filter:process { }` — that syntax doesn't trigger the rule. The `filter` **keyword** form does. The scoped task documents that so the next engineer doesn't lose an hour.

---

### Step C5 — Fast validation (2 min)

```powershell
Invoke-Pester -Path .\Tests\Rules\AvoidReservedWordsAsFunctionNames.tests.ps1 -CI
```

### Say

> Targeted Pester first — ~7 seconds on one file vs two minutes for the full suite. That's the inner loop.

**Expected:** 343+ passed (3 new tests), 0 failed.

---

### Step C6 — Intentional failure (3 min) ⭐ demo highlight

**Do:** In the filter positive test, change one line:

```powershell
$violations.Count | Should -Be 2   # wrong on purpose
```

**Save the file.**

### Say

> This is where early feedback matters. I introduced a bad assertion — expected 2 violations, should be 1.

**Expect:** `afterFileEdit` hook runs Pester; agent or Hooks output channel shows failure.

**If hook doesn't fire:**

```powershell
Invoke-Pester -Path .\Tests\Rules\AvoidReservedWordsAsFunctionNames.tests.ps1 -CI
```

### Say (recovery line)

> Hooks didn't fire — that happens outside Cursor or if hooks aren't loaded. Same gate runs manually; CI catches it on PR regardless.

**Fix:** Change back to `Should -Be 1`. Save.

---

### Step C7 — Full gate (2 min)

```powershell
.\build.ps1 -Test
```

### Say

> Full regression before PR. This is what contributor-gate.yml runs in CI.

**Expected:** 2261+ passed, 0 failed.

### Checkpoint ✓ (≈25:00)

Live path complete: task → artifacts → branch → tests → failure → fix → green.

### Pivot (if over 25:00)

> I'll skip re-running the full suite — we saw targeted Pester pass. Let me show how this serves PM, QA, and DevOps.

---

## Segment D — Multi-audience (25:00–35:00)

Spend ~2–3 min per role. Don't re-demo the live build.

### PM (2 min)

**Open:** `.cursor/skills/pssa-first-contribution/templates/issue-scope.md`

### Say

> PM doesn't need to read Pester. They get a scope doc with acceptance criteria, out-of-scope, and definition of done — generated from the same task file engineering uses. One source of truth.

Point at acceptance criteria checklist format.

---

### QA (2 min)

**Open:** `.cursor/skills/pssa-first-contribution/templates/test-plan.md`

### Say

> QA gets a test matrix: positive cases, negative cases, validation commands. CI uploads `testResults.xml` as an artifact they can review on PR.

**Optional show:** GitHub Actions → Contributor Gate workflow (if it ran on your fork).

---

### DevOps (3 min)

**Open:** `.cursor/hooks/block-unapproved-shell.ps1` (skim allowlist)  
**Open:** `.github/workflows/contributor-gate.yml`

### Say

> DevOps cares about parity and boundaries. Locally, hooks allowlist git, build.ps1, and Invoke-Pester — block or ask on everything else. CI runs the same build-and-test gate. Same policy, two enforcement points.

**Optional demo (10 sec):** In agent, try `curl https://example.com` — hook should ask or deny.

---

### Engineer (1 min)

**Open:** `.cursor/rules/pssa-pester-tests.mdc`

### Say

> Engineering gets conventions in rules, workflow in the skill, feedback in hooks. The team owns all of it — no vendor magic strings. When Pester patterns change, update one `.mdc` file.

### Say (bridge)

> One kit, four audiences. Not four separate tools that drift apart.

### Checkpoint ✓ (≈35:00)

Each role has a concrete artifact or file you can point to.

---

## Segment E — Limitations + design defense (35:00–42:00)

### Say (≈4 min — pick 4–5, don't read a list)

> I'll be direct about where this breaks down.
>
> **C# AST rules** need human review. I scoped the live demo to Pester because that's where I have depth; rule scaffolding is phase two.
>
> **Hooks are Cursor-local.** Engineers on VS Code without hooks still get CI. Hooks are acceleration, not the only gate.
>
> **`build.ps1 -Test` doesn't build first.** Easy to forget; the skill and README call it out, but it's a footgun.
>
> **Pester version pinning is real.** Pester 6 broke discovery in rehearsal. CI pins 5.7.1 for a reason.
>
> **Upstream merge isn't the goal.** We're proving contributor readiness — correct branch, tests, docs discipline — not shipping a Microsoft release.

### If asked "why not X?" (≈3 min)

| Question | Answer |
|----------|--------|
| Why not Copilot instructions? | Not repo-enforced. No CI parity. Team can't diff changes in PR. |
| Why not full RAG on the codebase? | Over-engineered for v1. Scoped task + rules gives 90% with 10% maintenance. |
| Why not Cursor SDK in CI? | Powerful for final round — doc generation, triage bots. API keys and flake risk for a 45-min screen. |
| Biggest risk? | Stale rules. Mitigation: small one-concern files; team updates when conventions change. |
| Why PSScriptAnalyzer vs their internal lib? | Handout stand-in. Kit ports by swapping `contributor-kit/tasks/` and rule content. |

### Checkpoint ✓ (≈42:00)

You said at least three limitations without being defensive.

---

## Segment F — Close (42:00–45:00)

### Say

> If we advance, this same artifact extends to a customer scenario: their scoped tasks, their CI secrets, their module boundaries in hooks. PM template becomes their feature brief. I wouldn't start over — I'd extend what you saw today.
>
> Happy to go deeper on any layer — the skill workflow, hook allowlist design, or how I'd onboard a second task.

### Stop talking at 45:00

Leave room for their questions. Don't fill silence.

---

## Rehearsal scoring rubric

After each run, score yourself 1–5:

| # | Criterion | Score (1–5) |
|---|-----------|-------------|
| 1 | Finished within 45 min (or knew where to pivot) | |
| 2 | Stated business problem before showing code | |
| 3 | PM/QA artifacts before code in live segment | |
| 4 | Intentional failure demo landed (or recovery line delivered) | |
| 5 | Named all four audiences with concrete artifacts | |
| 6 | Stated ≥3 limitations honestly | |
| 7 | Didn't over-explain PowerShell / Pester internals | |

**Pass:** Average ≥ 4, no criterion below 3.  
**Run again if:** Live build segment exceeded 18 min or you skipped multi-audience.

---

## Second runthrough differences

For run #2, add one constraint:

- [ ] **No scrolling** — keep files pre-opened in tabs
- [ ] **One interruption** — pause 30 sec mid-live-build; practice resuming with: *"Where we were: baseline green, now scaffolding tests."*
- [ ] **One skeptic question** — after Segment B, ask yourself: *"Why wouldn't the team just read CONTRIBUTING.md?"* Answer: *"They could — but CONTRIBUTING doesn't run Pester when you save a test file, doesn't block bad shell commands, and doesn't generate QA test plans. This encodes and enforces the doc."*

---

## Quick reference — copy/paste prompts

**Start demo:**
```
@pssa-first-contribution Start first contribution for task issue-2099-reserved-words
```

**Redirect if agent codes first:**
```
Stop. Generate issue-scope.md and test-plan.md from the skill templates before writing any code.
```

**Redirect if agent edits wrong files:**
```
Only edit files listed under "Files you may edit" in contributor-kit/tasks/issue-2099-reserved-words/TASK.md.
```

**Redirect if agent uses wrong syntax:**
```
Use the filter keyword form: filter while { 'test' }. Not function filter:while { }.
```

---

## Emergency exits

| Situation | Action |
|-----------|--------|
| `build.ps1 -Test` fails on clean branch | Show GitHub Actions green on `demo/contributor-kit`; debug offline |
| Agent won't follow skill | Drive manually using TASK.md; say: *"In production we'd tighten the skill — here's the bounded task driving behavior."* |
| Hooks dead | Run `Invoke-Pester` manually; open `.cursor/hooks.json` to show config |
| Totally stuck | Switch to `#2099-extend-filter-keyword-tests` branch: *"Here's the completed path; let me walk through the decisions."* |
