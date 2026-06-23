# AI Workflow Doctrine

A portable operating system for driving an AI coding agent on a real codebase.
**This layers on top of your repo's `CLAUDE.md` — it does not replace it.** Your
CLAUDE.md still governs all committed code (conventions, data model, the stack,
"read before you touch code", typing, tests). This file adds the operating system
*around* that: where humans gate, where AI runs unattended, what makes a green
test trustworthy, and the loop that fills the unattended work.

---

## 1. The one idea

**Humans own the *shapes*. AI fills them in. The quality of the *feedback loop*
decides how much filling-in you can trust.** Every stage below sorts work into
"shape it (human)" vs "fill it (AI)", and every "can I trust this?" reduces to
"how good is the feedback loop here?"

---

## 2. Two profiles

One doctrine, two trust profiles, because surfaces differ by *feedback loop*:

| Surface (example) | Profile | Feedback loop | Trust |
|---|---|---|---|
| Perceptual / ML / data work where correctness needs a human to judge (UX, audio, model output, domain expertise) | **HITL** | Slow, perceptual — no fast deterministic test can confirm "right" | Manual. You stay in the chair. |
| Typed business logic / API / library with a real, deterministic test suite | **earns-AFK** | Fast — tests are real and Test-Trust-audited | Can go AFK *once the tests are real and audited.* |

The boundary is not vague. **It is the feedback loop:** a clean, well-tested
interface is what lets you walk away; slow/perceptual feedback keeps you seated.

---

## 3. The three human gates

The whole AFK/HITL boundary is three sign-offs. Between them AI runs (research,
drafting, structural review, the loop). *At* them, you decide — your irreplaceable jobs:

1. **SHAPE it** — approve the spec / module interface. The design work. AI cannot own this.
2. **TAG it** — approve which tickets are `AFK` vs `HITL`. The boundary made literal: one signed field per ticket.
3. **JUDGE it** — run the QA-plan: Test-Trust audit (§5) + domain correctness only a human can judge + the deepening review (§9).

---

## 4. Module-shape rule — deep modules

Design **deep modules**: a *simple interface* hiding *substantial implementation*
(Ousterhout, *A Philosophy of Software Design*). Diagnostic: **trace a feature's
execution path — if it cuts diagonally across many small modules, they're too
shallow.** Collapse the scattered cluster into one deep module.

- **Wrapping a complex subsystem behind one narrow interface is the deep-module
  move** — one box, a simple edge, all the complexity hidden inside. The shallow
  anti-pattern scatters that logic across routers + services + workers.
- **Build the interface first, delegate the implementation.** Design the box edge
  (the human, high-leverage act); let AI fill the interior.
- **Tracer bullet first** (Pragmatic Programmer): a tiny end-to-end slice through
  all layers before expanding. Optimization candidates surface in QA (§9), not the spec.

---

## 5. Test Trust

A green checkmark is worthless until you know *what it asserts* and *whether it
could pass while the behavior is broken.* "Test passed → accept" becomes "test
passed → read what it claims and why it couldn't be lying → accept."

- **A (floor, everywhere)** — the review agent reports, per test: what it asserts +
  a verdict on *"could this pass while broken?"* Strong tests pin exact values from
  the fixture; loose tests (`assert x > y`) are fake-green candidates.
- **B (on critical/tuned constants)** — read the test code yourself for anything
  touching your project's tuned constants. A fake-green there is catastrophic.
- **C (on locked refactors)** — behavior-preserving changes to locked code require
  a before/after proof (behavior shown identical), not merely asserted.

Watch for a test name that promises more than the test exercises.

---

## 6. Artifacts & locations  (templates in `.claude/templates/`)

| Artifact | Shape | Who |
|---|---|---|
| **Spec / PRD** → `features/<name>.md` | destination + user stories + **interface (box edge) vs interior** + acceptance criteria + edge cases + open questions | `technical-pm` drafts; you SHAPE-gate |
| **Ticket** → `issues/NNN-slug.md` | title · **Blocked by** (DAG) · **`AFK`/`HITL` tag** · acceptance criteria | you decompose; you TAG-gate |
| **QA-plan** | Test-Trust checks · domain checks only a human can do · deepening review (§9) | you JUDGE-gate |

Optional, only when warranted: `research.md` (cache a hard research phase) ·
a prototype (produce *reusable* assets, not throwaway).

---

## 7. The Ralph loop (AFK execution)

Lives in `ralph/` + `issues/`. Tracer bullet: **`once.sh` (one iteration) before
`afk.sh` (loop).** Sandbox / container isolation deferred until one agent in a
loop proves its worth.

- **Context per run** = `issues/*.md` + last 5 commits (so the agent sees what's
  done) + `ralph/prompt.md`, re-gathered every iteration so the agent sees its own
  new commits.
- **`prompt.md` task-selection priority:** 1. critical bugfixes → 2. dev infra
  (tests/types/scripts — precursor to features) → 3. tracer bullets → 4. polish →
  5. refactors.
- **AFK-only:** the loop works `AFK`-tagged tickets, never `HITL`.
- **Completion sentinel:** no AFK tickets left → emit `<promise>NO MORE TASKS</promise>` → exit.
- **Graduation trigger** (HITL → allow the loop on a surface): a green,
  Test-Trust-audited suite covering the core contracts, with the review agent
  certifying the tests are real.

---

## 8. Agent fleet & when each fires

| Agent | Fires on | Role |
|---|---|---|
| `technical-pm` | a feature/problem, before code | drafts the spec; never writes implementation |
| `research-engineer` | one scoped, verified-source question, or a stack scan | research only; never writes implementation |
| `team-lead` | every spec & implementation | structural gate + Test-Trust enforcer; verify every claim against disk, run the tests yourself, reject fake-green; APPROVED / REVISE |

Domain correctness (perceptual, UX, domain-expert judgment) has **no agent** —
it's the human JUDGE gate (§3.3). An agent reading source can't *experience* the result.

---

## 9. QA "deepening" review

After work lands, the JUDGE gate includes a structural pass that *feeds the board*:

- Trace a feature's path (§4 diagnostic). Where it cuts across many shallow
  modules, name a **consolidation candidate**: the coupled cluster, *why* it's
  coupled, its testability (local-substitutable?), and the test gap (zero-test
  modules are the biggest gap).
- Each candidate becomes a **new ticket** (`issues/NNN-slug.md`) back on the board.
  QA is not the end of the line — it refills the queue. Optimization lives here,
  not in planning.
