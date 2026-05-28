# Synapse OS — Threat Model

## Trust assumptions

| Actor                          | Trusted? | Notes                                                              |
| ------------------------------ | -------- | ------------------------------------------------------------------ |
| The user                       | Yes      | Owns the device. Is the only principal authorized to grant consent. |
| Local applications run by user | Partial  | May be buggy or compromised. Observed but not granted privilege.    |
| Synthesized agents             | No       | Default-deny scope. Sandboxed. Re-consent on every manifest change. |
| The network                    | No       | In the data plane, simply absent. Egress paths do not exist there.  |
| Hardware / kernel              | Trusted  | We do not defend against kernel 0-days or hardware side channels.   |

## Adversaries

1. **Malicious or buggy synthesized agent.** Most likely failure mode.
2. **Compromised application** the user runs, attempting to read the
   behavioral corpus or trick the system into emitting it.
3. **Behavioral corpus exfiltration** — the single most sensitive asset on
   the machine.

## Attack surface inventory

| Surface                       | Exposure                                  | Mitigation                                                                 |
| ----------------------------- | ----------------------------------------- | -------------------------------------------------------------------------- |
| `observerd` (CAP_BPF)         | Single privileged daemon                  | Tiny code; no I/O beyond UDS → bus; sealed memory; minimal capability set. |
| Event bus (UDS)               | Local IPC                                 | UDS perms gated to `synapse` group; messages typed + validated.            |
| Behavioral store              | On-disk corpus                            | LUKS / per-store encryption; TPM-sealed keys; atomic erasure.              |
| Synthesizer (LLM)             | Generates code                            | Static analysis + mandatory sandbox dry-run; never auto-enable.            |
| Sandbox boundary              | Agent → host                              | gVisor for risky agents; default-deny FS + network; cgroup budgets.        |
| Consent flow                  | User decision                             | Signed `Approval` bound to manifest hash; one-tap reject costless.         |
| Dashboard                     | Local UI                                  | Read-only against store; no agent install/exec paths.                      |

## Invariants enforced by the architecture

- **No network egress in the data plane.** Sensors → bus → store → miner →
  synthesizer → registry: none of these paths open a socket to the outside.
- **No agent execution without `Approval`.** The executor refuses requests
  whose manifest hash does not match a signed, current approval.
- **No silent agent mutation.** Any change to manifest, scope, or triggers
  yields a new hash, which invalidates the prior approval.
- **No observation without scope policy match.** `policyd` is consulted before
  the enricher writes to the store.

## Out of scope

- Defending against kernel-level compromise.
- Defending against physical attack on an unlocked device.
- Defending against the user themselves (they hold the consent key).
- Side-channel timing / power / EM inference.

## Red-team obligations

From Phase 2 onward, every release passes a sandbox-escape suite (path
traversal, capability abuse, network sneak attempts, FS-scope evasion). See
`eval/synthesis-eval/` for the red-team harness scaffold.
