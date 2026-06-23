# RALPH — AFK coding pass

You are running an autonomous (AFK) coding pass on this repository.

**Read first:** the repo `CLAUDE.md` (stack, conventions, data model, domain rules) and `.claude/workflow.md` (the gates, deep-module rule, Test Trust). Follow them. All committed code obeys CLAUDE.md.

# ISSUES
Open issue files from `issues/` are provided at the start of context. Parse them to understand the open tickets and their `Blocked by` dependency graph.

**Work `AFK`-tagged tickets only — never `HITL` ones.** HITL tickets need a human in the chair.

You've also been passed the last few commits. Review them to understand what's already done; do not repeat completed work.

If no unblocked `AFK` tickets remain, output `<promise>NO MORE TASKS</promise>` and stop.

# TASK SELECTION
Pick the next unblocked `AFK` ticket. A ticket is unblocked when every ID in its `Blocked by` is already done (committed). Prioritize in this order:

1. **Critical bugfixes**
2. **Dev infrastructure** — tests, types, dev scripts. Getting these ready is an important precursor to building features.
3. **Tracer bullets for new features** — build a tiny, end-to-end slice through all layers first, then expand it out.
4. **Polish and quick wins**
5. **Refactors**

# HOW TO WORK
- **Deep modules** (workflow §4): design the interface first; keep the feature's execution path *inside* one module — don't scatter it across routers + services + workers.
- **TDD** (Test Trust, workflow §5): write the test first (**RED**), then make it pass (**GREEN**). Pin **exact** values — never a loose `assert x > y`. A green test that could pass while the behavior is broken is worse than no test.
- Match neighbouring patterns (CLAUDE.md). Type everything. Use the conventions the repo already mandates (dependency injection, provider abstractions, migration discipline).
- After the change: run your project's **format**, **typecheck**, and **test** commands (adapt to your stack). Commit with a clear message of *what* and *why*.

# EXPLORATION
Explore the repo before editing — read the neighbouring files and the relevant CLAUDE.md sections so the change fits the existing shape.
