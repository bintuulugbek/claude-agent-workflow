<!-- Template for the JUDGE-gate artifact (workflow §3.3). For you to run after
work lands. This is where the loop ends AND where the board refills. Delete these
comments when filling. -->

# QA Plan: <name>

> JUDGE gate. Run by you after the work lands.

## 1. Test Trust (workflow §5)
team-lead's per-test summary attached. For each test:
- [ ] What does it assert? (exact values pinned, or a loose `>` / `is not None`?)
- [ ] **Could it pass while the behavior is broken?** (loose assert · name promises more than it exercises · invariant rests on a sibling test)
- [ ] **B** — tuned/critical constants touched? Read that test's code myself.
- [ ] **C** — behavior-preserving refactor of locked code? Before/after proof present, not just asserted.

## 2. Domain checks (no agent has this — only a human can judge)
The correctness an agent reading source can't confirm — UX, perceptual quality,
domain-expert judgment specific to this project.
- [ ] Output is correct where only a human can tell (look at it / use it / hear it)
- [ ] Canonical / source-of-truth data was used for matching only — never mutated
- [ ] `<feature-specific human-only checks>`

## 3. Deepening review (workflow §9) — refills the board
- Trace the feature's execution path. Does it cut across many shallow modules?
- For each consolidation candidate, record: the coupled cluster · *why* coupled · testability (local-substitutable?) · test gap (zero-test = biggest gap).
- [ ] New ticket filed in `issues/NNN-slug.md` for each candidate.

## Verdict
`PASS` · `BACK TO BOARD` (new tickets filed) · `REVISE`
