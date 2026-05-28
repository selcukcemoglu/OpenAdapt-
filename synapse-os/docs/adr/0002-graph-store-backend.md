# ADR-002 — Behavior-graph backend

**Status:** Accepted
**Decision:** Default to a **SQLite graph schema** behind the `GraphStore`
trait; **LadybugDB** is the documented upgrade path; **Kùzu is rejected**.

## Context

The behavior graph stores `action → context → outcome` edges and is read by
the miner for multi-hop pattern queries. At single-user scale, we already run
SQLite for the event log and vectors; adding a second engine costs us atomic
erasure, backup simplicity, and operational surface area.

## Options

- **SQLite (graph schema, recursive CTEs).** Zero new dependencies; queries
  expressible; co-located with events and vectors → one transactional
  "forget" sweep.
- **LadybugDB (embedded columnar graph, MIT, active fork).** Native graph
  queries; community-maintained successor to Kùzu.
- **Kùzu (embedded graph DB).** **Rejected.** Despite the MIT license, it was
  archived in October 2025 after an Apple acqui-hire. Building a multi-year
  project on an unmaintained dependency is unacceptable.
- **Neo4j.** Rejected — far too heavy for on-device, license concerns for the
  commercial edition.

## Decision and rationale

Start on SQLite because it collapses the storage stack. Hide the backend
behind a `GraphStore` trait (`crates/store/src/graph.rs`) so the miner does
not depend on the concrete engine. When SQLite's recursive-CTE perf becomes
the bottleneck, swap in LadybugDB without touching higher layers.

## Consequences

- The miner stays portable across backends.
- Anyone tempted to "just use Kùzu" should re-read this ADR.
