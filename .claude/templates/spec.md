<!-- Template for features/<name>.md — the SHAPE-gate artifact. Drafted by
technical-pm, approved by you (gate 1). Extends your repo's CLAUDE.md; reference
its conventions, don't restate them. Delete these comments when filling. -->

# Spec: <name>

> Status: `DRAFT` → `SHAPE-gated ✅`  ·  Profile: `HITL` | `AFK`  ·  Author: technical-pm

## Destination
One paragraph, in the user's words: what this is and why it exists. The end state, not the steps.

## User stories
- As a `<role>`, I want `<capability>`, so that `<outcome>`.

## Module shape (deep module — workflow §4)
- **Interface (the box edge):** the public surface callers see — signatures, inputs/outputs, types, and **units** (sec vs ms, sync vs async, key vs raw bytes). Keep it small.
- **Interior (hidden):** what's encapsulated behind the edge. Callers must not depend on any of it.
- **Why deep, not scattered:** the feature's execution path stays *inside* this box — it does not cut diagonally across routers + services + workers.

## Contract
Exact I/O, data shapes, types, units. Error model. This section is what prevents rework — be precise.

## Implementation notes
Seams and dependencies. Follow the repo's CLAUDE.md conventions (dependency injection, provider abstractions, migration discipline — reference, don't restate). Justify the design; don't over-engineer.

## Acceptance criteria
Concrete and **testable** — each maps to a real test that pins exact behavior (Test Trust §5), not a loose `assert x > y`.
- [ ] …

## Edge cases & failure modes
What happens on bad input or a failed stage.

## Dependencies & risks

## Found broken (out of scope)
Flag, don't fix. Note it here; don't silently repair or ignore.

## Open questions (human decides)
The decisions only you can make. List them and **stop** — never guess an answer and bake it in.
