# Consent UI

The only thing in Synapse OS that produces a signed `Approval`. Shares
the Tauri shell with the dashboard but is a strictly separated namespace
so review is auditable.

## The flow

1. Synthesizer publishes a `ConsentRequest` on the bus.
2. Consent UI surfaces it as a card with:
   - the proposed agent's `name`, `rationale`, and provenance
   - the **generated source** (syntax-highlighted, fully visible)
   - the declared `Scope` (FS / env / network — network is always shown,
     in red if non-empty)
   - the declared `Trigger`s
   - the **dry-run diff** the verify step produced
3. User chooses: **Approve**, **Edit & Approve**, or **Reject**.
4. On approve, the UI signs an `Approval` bound to the manifest hash
   (or to the edited manifest's hash if the user changed anything),
   and writes it to the registry.

Rejection is deliberately costless — one tap, the candidate is downscored
so we don't ask again about the same thing soon, and the draft is dropped.
