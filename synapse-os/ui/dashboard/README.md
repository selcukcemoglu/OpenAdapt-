# Transparency Dashboard

Tauri + Svelte. Local-only. Reads only from the behavioral store and the
immutable audit log via UDS gRPC; **never** writes to either, and **never**
mutates the agent registry or approvals (those flows live in `../consent/`).

## Views

- **What was observed** — windowed event timeline with category filters,
  redaction marks, and an "erase this slice" affordance.
- **Why was this agent made** — provenance from approved agent →
  TaskCandidate → example events.
- **What has each agent done** — ExecutionRecord history with diffs.
- **Kill switches** — pause observation, pause agents, per-agent disable.
- **Storage** — retention TTLs, total size, "forget everything" panic.

## Tech

- Tauri 2 (Rust backend, system-tray friendly).
- Svelte 5 + Vite.
- No external CDN; all assets bundled. The dashboard satisfies the
  "no network egress in the data plane" tenet.
