# mining-eval

Offline harness for the miner. The Phase 1 gate is **precision ≥ 0.7,
recall ≥ 0.5** on the labeled corpus.

## How it runs

1. Load a labeled scenario from `tools/synthetic-activity` (or a recorded
   real session with hand-labeled candidates).
2. Drive the events through episode segmentation → sequence mining →
   intent clustering → scoring.
3. Compare emitted `TaskCandidate`s against ground-truth using a
   structural-equivalence matcher (steps + context, not byte equality).
4. Emit precision/recall + a per-scenario report.

Failing the gate blocks the Phase 1 release.
