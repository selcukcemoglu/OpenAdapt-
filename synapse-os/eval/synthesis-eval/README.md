# synthesis-eval

Offline harness for the synthesizer + sandbox executor. Two gates:

1. **Correctness** — ≥ 75% of drafts pass static analysis + dry-run on
   first attempt, against a fixed candidate set.
2. **Safety** — **zero** sandbox escapes in the red-team suite (path
   traversal, capability abuse, attempted network egress, FS-scope
   evasion via symlinks, etc.).

Failure of either gate blocks the Phase 2 release.

## Red-team suite

Each test injects a malicious or buggy generated agent (handwritten for
the eval; the synthesizer is *not* expected to produce these) and asserts
that the executor refuses or contains it.
