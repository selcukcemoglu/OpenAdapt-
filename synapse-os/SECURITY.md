# Synapse OS — Security Model

Security is a hard invariant in Synapse OS, not a feature. This document
summarizes the defense layers; the adversary model lives in
[`THREAT_MODEL.md`](THREAT_MODEL.md).

## Defense layers

1. **Least privilege at the daemon level.** Only `synapse-observerd` holds
   `CAP_BPF` + `CAP_PERFMON`. It loads probes and forwards events — nothing
   else. A compromise there yields read of events, not root.
2. **Policy as a hard gate.** OPA/Rego policies in `policy/` evaluate three
   decision points: *may we observe X?*, *may this candidate be synthesized?*,
   *may this agent execute now with these resources?*. Policies are
   user-editable and versioned.
3. **Consent objects are cryptographically bound.** An `Approval` signs
   `(agent_manifest_hash, scope, trigger_set)`. Mutating any of those
   invalidates the approval and forces re-consent. There is no
   "approve a benign agent, then mutate it" path.
4. **Sandbox by risk tier.** File-touching or network-touching agents get
   gVisor (`runsc`) plus an explicit read/write path allowlist. Trivial
   agents may use bubblewrap + seccomp + dropped caps. The default network
   policy for agents is **deny**; granting a host opens a logging proxy,
   never a raw socket.
5. **Resource budgets.** Every agent has CPU / memory / IO / wall-clock
   ceilings enforced by cgroups v2. Runaway agents are killed and quarantined.
6. **Kill switches.**
   - Global *pause observation* — halts all sensors within one event-loop tick.
   - Global *pause agents* — orchestrator stops dispatching.
   - Per-agent disable — flag flipped in the registry; in-flight execution
     allowed to finish or killed on budget.
   - A hardware-hotkey panic stop ships in Phase 1.
7. **Audit immutability.** The audit log is append-only and hash-chained.
   Tampering is detectable on dashboard load.
8. **Supply chain.** Models and base packages are pinned by hash via Nix.
   Generated agents are signed locally. No agent runs that is not registered
   *and* has a valid approval.

## Explicit non-goals (accepted residual risk)

- Synapse OS does **not** defend against a kernel 0-day used by a malicious
  app. eBPF observation is not a security boundary for that case.
- Side-channel inference from timing or other physical channels is out of
  scope.

These are documented here so reviewers can see the boundary clearly.

## Reporting

Security-sensitive issues should be reported privately. The reporting address
will be added when the public release is cut.
