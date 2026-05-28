# Synapse OS — Agent Runtime Contract

This is the language-agnostic behavioral contract every Synapse agent must
satisfy. The protobuf manifest in `proto/agent/v1/manifest.proto` is the
machine-readable declaration; this document is its prose companion.

## Inputs

The executor hands the agent a read-only `Context` as a JSON document on
**stdin**:

```json
{
  "run_id": "01J...",
  "approval_id": "01J...",
  "trigger": {
    "kind": "KIND_INOTIFY",
    "event": { "path": "/home/.../Downloads/invoice-acme.pdf" }
  },
  "scope": {
    "fs_read":  ["/home/.../Downloads"],
    "fs_write": ["/home/.../Finance/Invoices"],
    "allowed_hosts": []
  },
  "budget": { "cpu_ms": 5000, "mem_mb": 256, "wall_s": 30 }
}
```

The agent must not assume any environment, filesystem, or network access
beyond what is present in `Context.scope`. Default-deny is enforced by the
sandbox, but the agent should also self-check before acting.

## Outputs

A structured `Result` JSON document on **stdout**:

```json
{
  "ok": true,
  "summary": "Filed 3 invoices.",
  "diffs": [
    { "op": "RENAME", "from": ".../invoice-acme.pdf",
                       "path": ".../Finance/Invoices/2026-05/2026-05-acme.pdf" }
  ]
}
```

Plus a typed exit code:

| Exit | Meaning                                  |
| ---- | ---------------------------------------- |
| 0    | Success                                  |
| 10   | Scope insufficient — see EscalationRequest |
| 20   | User-correctable failure (logged, surfaced) |
| 30   | Internal error (logged, quarantined)     |

## Escalation

If the agent discovers it needs more scope to do its job, it must NOT
attempt to widen anything. It emits an `EscalationRequest`
(see `proto/consent/v1/approval.proto`) on **stderr** as a single-line
JSON record prefixed with `ESCALATE:` and exits with code 10. The
orchestrator routes it back to the consent UI.

## Forbidden

- Opening sockets (denied by the sandbox; redundant check encouraged).
- Writing outside `scope.fs_write`.
- Reading outside `scope.fs_read`.
- Spawning long-lived background processes.
- Mutating its own manifest or approval file.
