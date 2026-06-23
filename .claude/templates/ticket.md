<!-- Template for issues/NNN-slug.md — the TAG-gate artifact. Decomposed from a
spec, the AFK/HITL tag signed by you (gate 2). The Ralph loop reads these and
works AFK-tagged only. Delete these comments when filling. -->

# NNN — <title>

- **Tag:** `AFK` | `HITL`   <!-- the loop runs AFK-only; HITL stays in your chair -->
- **Blocked by:** `none` | `NNN, NNN`   <!-- forms the dependency DAG -->
- **Priority:** `bugfix` | `dev-infra` | `tracer-bullet` | `polish` | `refactor`
- **Spec:** `features/<name>.md`

## Goal
One sentence — the slice this ticket delivers. For a feature, prefer a tracer bullet (workflow §4): a tiny end-to-end slice first.

## Acceptance criteria
- [ ] testable check that maps to a test pinning exact behavior

## Notes
Constraints, gotchas, which box edge (interface) this touches.
