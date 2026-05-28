# ADR-001 — Distribution Base: NixOS vs Debian/Ubuntu

**Status:** Accepted
**Decision:** **NixOS** base, with a Debian-derived "compat profile" considered
for Phase 4 enterprise reach.

## Context

The core feature is that **agents propose changes to the system itself**
("install this tool", "enable this service", "add this cron-like trigger").
That makes the system-config model a load-bearing architectural choice, not a
packaging preference.

## Options

### NixOS

- **For:** Declarative system config (`configuration.nix`) means agent-proposed
  changes are **diffable, reviewable, and atomically applied or rolled back**.
  This is almost purpose-built for "let an agent safely propose a system
  change" — the proposal is a config diff, and a bad result is one
  `nixos-rebuild switch --rollback` away. Reproducible builds pin the *entire*
  closure (kernel, model, agents) by hash — directly serving privacy/audit and
  the "production, reproducible" tenet. The Nix store gives content-addressed
  agent artifacts for free.
- **Against:** Steeper learning curve; smaller user base; some proprietary
  drivers/software are fiddlier; the Nix language is its own cost. eBPF tooling
  works but needs care in the pinned-kernel setup.

### Debian/Ubuntu

- **For:** Huge user base and hardware/software compatibility; familiar to most
  contributors; easiest path to "people will actually run this".
- **Against:** Imperative, mutable system state. An agent proposing a system
  change has no clean transactional/rollback story — exactly the dangerous
  case. We'd end up *rebuilding* a declarative overlay to make agent-driven
  config changes safe, i.e. reinventing the part NixOS gives us natively.

## Decision and rationale

Choose **NixOS**. The single most novel and risky capability — agents
mutating the host — is *safe by construction* on NixOS (reviewable diff +
atomic rollback) and *dangerous by default* on Debian. Reproducibility and
content-addressed artifacts are strong secondary wins for an audit- and
privacy-centric system.

## Consequences and mitigations

- **Adoption friction** → ship a polished ISO and a desktop profile so the Nix
  complexity is hidden for end users; expose agent-proposed system changes as
  plain-English diffs, not Nix code.
- **Hardware edge cases** → maintain a tested hardware list; document fallbacks.
- **Enterprise reach (Phase 4)** → if large Debian/Ubuntu fleets demand it, the
  observe/mine/synthesize stack is OS-agnostic above the sensor layer; a
  "compat profile" can run the control plane on Debian *without* the
  safe-config-mutation feature, which is then clearly flagged as a
  reduced-safety mode.
