# Synapse OS — Architecture

> This document is the rendered, in-tree version of the System Architecture
> Document from the build specification. It is the reference for contributors;
> the build spec remains the source of truth for *why* these choices were made.

## 1. Tenets → architectural consequences

| Tenet                     | Consequence                                                                                 |
| ------------------------- | ------------------------------------------------------------------------------------------- |
| Privacy by design         | No network egress path in the data plane. Local-only store. Local LLM.                      |
| Consent-first             | Agents cannot run without a signed `Approval` bound to the agent manifest hash.             |
| Modular / replaceable     | Every layer talks over a versioned schema (protobuf) and the NATS JetStream bus.            |
| OSS-preferred             | eBPF, Wayland, NixOS, llama.cpp, sqlite-vec, OPA, gVisor.                                   |
| Production mindset        | Kill switches, threat model, resource budgets, and rollback designed in Phase 0.            |

## 2. Logical components

```
                      ┌──────────────────────────────┐
                      │          USER PLANE           │
                      │  Dashboard │ Consent │ NL UI  │
                      └──────────┬────────────┬──────┘
                                 │            │
┌────────────────────────────────────────────────────────────────────┐
│                       CONTROL PLANE (daemon set)                     │
│                                                                      │
│  observerd ──▶ eventbus ──▶ enricher ──▶ miner ──▶ synthesizer       │
│       │                       │            │            │            │
│       ▼                       ▼            ▼            ▼            │
│  ┌──────────── DATA-PLANE SENSORS ─────────────┐  ┌──────────────┐  │
│  │ eBPF │ shell │ clipboard │ compositor-tap   │  │  registry    │  │
│  └──────────────────────────────────────────────┘  └──────┬───────┘  │
│                                                            │          │
│                                                  ┌─────────▼──────┐  │
│                                                  │ orchestrator   │  │
│                                                  └─────────┬──────┘  │
│                                                  ┌─────────▼──────┐  │
│                                                  │   executor     │  │
│                                                  │  (gVisor/bwrap)│  │
│                                                  └────────────────┘  │
│                                                                      │
│            policyd (OPA/Rego) gates observation/synthesis/exec       │
└──────────────────────────────────────────────────────────────────────┘
```

### Privilege boundaries

- `observerd` is the only privileged daemon (CAP_BPF + CAP_PERFMON, nothing else).
- All other control-plane daemons run unprivileged under the `synapse` system user.
- Agents run in the sandbox under an ephemeral UID with no ambient capabilities.

## 3. Data flow (the loop)

```
observe → enrich → store/mine → synthesize → CONSENT → execute → feedback
```

The loop is **append-only and auditable**. Every transition writes an immutable
record so that the provenance of every agent — from approved manifest back to
the events that justified it — is replayable.

## 4. Layer technology choices

| Layer            | Choice                                            | Why                                                                   |
| ---------------- | ------------------------------------------------- | --------------------------------------------------------------------- |
| eBPF             | libbpf + CO-RE via Aya/libbpf-rs                  | Kernel-version portable; memory-safe userspace loader.                |
| Event bus        | NATS JetStream (embedded)                         | Single static binary, low memory, durable consumers, subject hierarchy. |
| Behavior graph   | SQLite graph schema (recursive CTEs)              | One engine, atomic erasure. LadybugDB is the documented upgrade path. |
| Vector store     | sqlite-vec                                        | Zero-ops, co-located with event log; atomic retention/erasure.        |
| LLM runtime      | llama.cpp (Ollama-compatible API on top)          | Broadest hardware support; fine-grained control.                      |
| Synthesis forms  | shell · python · langgraph (post-MVP)             | Template-constrained generation shrinks the search space.             |
| Sandbox          | gVisor (strong tier) + bwrap+seccomp (light tier) | Risk-tiered isolation.                                                |
| Policy           | OPA / Rego                                        | Three decision points: observe, synthesize, execute.                  |
| Distro base      | **NixOS** (see ADR-001)                           | Atomic, reviewable, rollback-able agent-proposed system changes.      |

**Do NOT use Kùzu** — it was archived in October 2025. The store abstraction
exists so the backend can move to LadybugDB without touching the miner.

## 5. Interfaces (summary)

| Edge                        | Transport               | Schema (in `proto/`)              |
| --------------------------- | ----------------------- | --------------------------------- |
| Sensors → bus               | UDS → NATS JetStream    | `activity.v1.ActivityEvent`       |
| Bus → miner                 | JetStream pull consumer | `activity.v1.EnrichedEvent`       |
| Miner → synthesizer         | JetStream + Store       | `mining.v1.TaskCandidate`         |
| Synthesizer → registry      | local gRPC              | `agent.v1.{AgentDraft,Manifest}`  |
| UI ↔ control plane          | local gRPC over UDS     | `consent.v1.{Request,Approval}`   |
| Orchestrator → executor     | gRPC                    | `exec.v1.{Request,Record}`        |
| Policy (everywhere)         | embedded OPA            | `policy.v1.{Input,Decision}`      |

## 6. Security model

See [`SECURITY.md`](SECURITY.md) and [`THREAT_MODEL.md`](THREAT_MODEL.md).

## 7. ADRs

- [ADR-001 — Distribution Base: NixOS](docs/adr/0001-distribution-base.md)
