# Runbooks

Operational runbooks for Synapse OS. Each runbook has: trigger condition,
diagnostic steps, remediation, and rollback. Planned:

- `incident-runaway-agent.md` — an agent burns CPU / IO past budget.
- `incident-sandbox-escape.md` — red-team or live escape report.
- `rollback-system-change.md` — agent-proposed system change went wrong;
  `nixos-rebuild switch --rollback` walkthrough.
- `key-rotation.md` — rotating the local signing key without invalidating
  all approvals (re-sign in place, audit-logged).
