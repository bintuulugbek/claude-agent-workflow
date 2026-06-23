# 001 — Test fixture + CI baseline for service tests

- **Tag:** `AFK`
- **Blocked by:** `none`
- **Priority:** `dev-infra`
- **Spec:** none (dev-infra precursor)

## Goal
Provide a reusable test fixture giving each test a fresh, isolated environment (an in-memory or temp backing store) plus a `seed_base_data` helper — so tests run fast and deterministically without external services. This is the feedback loop that lets a surface earn AFK (workflow §7 graduation trigger).

## Acceptance criteria
- [ ] A shared fixture (e.g. `conftest.py` / test setup) yields a fresh, isolated environment per test, torn down afterward.
- [ ] A `seed_base_data` helper seeds the minimal rows/state a typical test needs.
- [ ] One example test uses the fixture and asserts an **exact** seeded value — proving the fixture works (Test Trust §5), not a loose `is not None`.
- [ ] The format / typecheck / test commands all pass green.

## Notes
Mirror the project's existing test setup and conventions (CLAUDE.md). The in-memory / local swap is the "local-substitutable" pattern that makes a surface AFK-eligible. Don't touch production migrations; build the test environment directly for speed.
