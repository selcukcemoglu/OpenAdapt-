# Synapse OS

> An AI-native Linux distribution that observes user activity, mines repeatable
> workflows, and synthesizes consent-gated, sandboxed agents to automate them —
> **entirely on-device**.

This is the source tree for Synapse OS. It is a monorepo containing the system
image (NixOS), the control-plane daemons (Rust), the ML services (Python), the
schemas (`proto/`), the policies (Rego), and the user-facing UIs.

## Tenets

- **Privacy by design** — no network egress path in the data plane.
- **Consent-first** — every agent execution is bound to a signed approval.
- **Modular / replaceable** — every layer talks over a versioned schema.
- **OSS-preferred** — no proprietary runtime is load-bearing.
- **Production mindset** — kill switches, threat model, and rollback from Phase 0.

## Layout

See [Repository Structure](#layout) below and the architecture document at
[`ARCHITECTURE.md`](ARCHITECTURE.md).

```
synapse-os/
├── proto/        # THE CONTRACT. Single source of truth between layers.
├── crates/       # Rust components (control plane, sensors, executor)
├── services/     # Python components (miner, synthesizer, LLM runtime)
├── ui/           # Tauri + Svelte dashboard & consent flow
├── policy/       # Rego policies (observation / synthesis / execution)
├── agents/       # Manifest contract, stdlib agents, generation templates
├── nixos/        # NixOS modules, profiles, and ISO definition
├── tools/        # Dev/ops tooling (event replay, synthetic activity)
├── eval/         # Offline evaluation harnesses (mining / synthesis)
└── docs/         # ADRs, rendered interface docs, runbooks
```

## Building

The full build is orchestrated by `just`:

```bash
just build      # cargo + proto + python wheels
just test       # rust + python + opa policy tests
just image      # build a bootable NixOS ISO
just demo       # run the invoice-filing MVP demo
```

A reproducible dev shell is provided by the root Nix flake:

```bash
nix develop
```

## Phase 0 status

This tree is currently scaffolding only — directories, schemas, and crate
stubs in place so `just build` succeeds before any logic is written. See the
roadmap in the build specification and `docs/adr/` for the decisions taken.

## License

See `LICENSE` (added when the public release is cut).
