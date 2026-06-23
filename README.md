# Claude Agent Workflow

> A portable, spec-driven operating system for driving an AI coding agent on a real codebase — so you stay in control of the *shapes* while the agent fills them in.

Most "AI coding" is a chat box and hope. This is the opposite: a small set of
**human gates**, **specialized agents**, and an **autonomous loop** that together
decide *where a human must sign off* and *where the AI can safely run unattended*.
Drop it into any repo — it layers on top of that repo's own `CLAUDE.md`.

---

## The one idea

> **Humans own the *shapes*. AI fills them in. The quality of the *feedback loop* decides how much filling-in you can trust.**

Every decision in this rig reduces to one question: *how good is the feedback loop
here?* A fast, deterministic test suite means you can walk away. Slow, perceptual
feedback (UX, model output, anything only a human can judge) means you stay in the chair.

---

## The pipeline

Seven stages from idea to shipped — and QA doesn't end the line, it **refills the board**.

```mermaid
flowchart LR
    A([💡 Idea]) --> B[🔍 Research]
    B --> C[🧪 Prototype]
    C --> D[📋 PRD / Spec]
    D --> E[🗂️ Kanban tickets]
    E --> F[⚙️ Implementation loop]
    F --> G[✅ QA / Review]
    G -. refills the board .-> E

    style A fill:#1f2937,stroke:#60a5fa,color:#fff
    style D fill:#1e3a5f,stroke:#60a5fa,color:#fff
    style E fill:#1e3a5f,stroke:#60a5fa,color:#fff
    style G fill:#14532d,stroke:#4ade80,color:#fff
    style B stroke-dasharray: 5 5
    style C stroke-dasharray: 5 5
```

*Research and Prototype are optional (dashed) — use them only when the problem is genuinely unknown.*

---

## The three human gates

The entire human/AI boundary is **three sign-offs**. Between them the AI runs;
*at* them, you decide. These are the jobs an agent cannot own.

```mermaid
flowchart TB
    subgraph AI["🤖 AI runs — between the gates"]
        direction LR
        R[research] --> DR[draft spec]
        IMP[implement<br/>loop] --> SR[structural<br/>review]
    end
    subgraph HUMAN["🧑 Human decides — at the gates"]
        direction LR
        S["1 · SHAPE<br/>approve the spec / interface"]
        T["2 · TAG<br/>AFK vs HITL per ticket"]
        J["3 · JUDGE<br/>run the QA plan"]
    end

    DR --> S --> T --> IMP
    SR --> J
    J -. files new tickets .-> T

    style HUMAN fill:#1e293b,stroke:#f59e0b,color:#fff
    style AI fill:#0f172a,stroke:#38bdf8,color:#fff
    style S fill:#78350f,stroke:#f59e0b,color:#fff
    style T fill:#78350f,stroke:#f59e0b,color:#fff
    style J fill:#78350f,stroke:#f59e0b,color:#fff
```

- **SHAPE it** — approve the spec / module interface. The design work.
- **TAG it** — mark each ticket `AFK` (the loop may run it) or `HITL` (you stay seated). One signed field.
- **JUDGE it** — run the QA plan: Test-Trust audit + the domain checks only a human can do + the deepening review.

---

## Test Trust — a green check is not enough

A passing test is worthless until you know *what it asserts* and *whether it could
pass while the behavior is broken*. The rig treats every green check as a claim to verify:

- **A (floor)** — the review agent reports, per test, what it asserts and whether it could pass while broken. Loose asserts (`assert x > y`, `is not None`) are fake-green candidates.
- **B (critical constants)** — you read the test yourself for anything touching the project's tuned/critical constants.
- **C (locked refactors)** — behavior-preserving changes demand a before/after proof, not an assertion.

> A fake-green test is worse than a failing one. This discipline is why a surface can *earn* the right to run AFK.

---

## The agents

Three specialized agents in `.claude/agents/`. None of them ship code unreviewed —
the spec is drafted, then **verified against the real codebase** before anything is built.

| Agent | Fires on | Role |
|---|---|---|
| **`technical-pm`** | a feature/problem, before code | Turns the request into a precise `features/<name>.md` spec — grounded in evidence (read/grep/run, `file:line` + real output), never assumptions. Writes specs only. |
| **`research-engineer`** | one scoped question, or a stack scan | Source-verified research — never cites anything it didn't open this session, quotes the real evidence, flags what it can't verify. Research only. |
| **`team-lead`** | every spec & implementation | The approval gate + Test-Trust enforcer. Re-checks every claim against disk, runs the tests itself, rejects fake-green. Returns `APPROVED` or a numbered revision list. |

The guiding rule across all three: **verify, never trust.** It exists because of a
real failure — an agent once reported fixing four bugs that were never changed. A
"done" claim counts only once you've seen it on disk with your own tools.

---

## The Ralph loop (AFK execution)

When tickets are tagged `AFK`, an autonomous loop works the board on its own. It
re-gathers context every iteration — so the agent always sees its own latest commits.

```mermaid
flowchart TD
    Start([▶ run once.sh]) --> Ctx["📥 Gather context<br/>issues/*.md · last 5 commits · ralph/prompt.md"]
    Ctx --> Run["🤖 Run agent<br/>pick next unblocked AFK ticket · TDD · commit"]
    Run --> Q{AFK tickets<br/>left?}
    Q -- yes --> Ctx
    Q -- no --> Exit([🏁 emit NO MORE TASKS → exit])

    style Start fill:#0f172a,stroke:#38bdf8,color:#fff
    style Q fill:#78350f,stroke:#f59e0b,color:#fff
    style Exit fill:#14532d,stroke:#4ade80,color:#fff
```

Task-selection priority: **bugfixes → dev-infra → tracer bullets → polish →
refactors.** The loop never touches `HITL` tickets, and a `<promise>NO MORE
TASKS</promise>` sentinel ends the run cleanly.

---

## How to use it in your repo

1. Copy `.claude/`, `ralph/`, and `issues/` into your repo's root.
2. (Optional) gitignore them if the rig should stay private: add `.claude/`, `ralph/`, `issues/`.
3. The doctrine + agents reference *your* repo's `CLAUDE.md` — they **layer on it, they don't replace it.** Make sure your `CLAUDE.md` covers your stack, conventions, and domain rules.
4. Adapt `ralph/prompt.md`'s format / typecheck / test commands to your stack.
5. Make the loop executable and run one iteration: `chmod +x ralph/once.sh && ./ralph/once.sh`.

---

## Project structure

```
.claude/
  workflow.md            # The doctrine — read this first
  agents/
    technical-pm.md      # Drafts specs from evidence; never writes code
    research-engineer.md # Source-verified research; never writes code
    team-lead.md         # Approval gate + Test-Trust enforcer
  templates/
    spec.md              # SHAPE-gate artifact → features/<name>.md
    ticket.md            # TAG-gate artifact → issues/NNN-slug.md
    qa-plan.md           # JUDGE-gate artifact
ralph/
  prompt.md              # The AFK loop's task-selection doctrine
  once.sh                # One AFK iteration (tracer bullet before the full loop)
issues/
  001-*.md               # A sample ticket
```

---

*Inspired by Matt Pocock's "Workflow for AI Coding", John Ousterhout's
*A Philosophy of Software Design* (deep modules), and the Pragmatic Programmer's
tracer-bullet idea.*
