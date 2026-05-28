# observerd — eBPF programs

CO-RE eBPF programs authored in C and consumed by the userspace loader in
`../src/`. Authored against libbpf headers; portability provided by CO-RE
relocations (no per-kernel recompilation).

Planned programs (Phase 0):

| File              | Probe set                                  | Notes                              |
| ----------------- | ------------------------------------------ | ---------------------------------- |
| `syscalls.bpf.c`  | enter/exit on a small allowlist            | Aggregated in-kernel; ringbuf out. |
| `fileio.bpf.c`    | `open`, `openat`, `rename`, `unlink`       | Path resolution best-effort.       |
| `proctree.bpf.c`  | `sched_process_exec`, `sched_process_exit` | Builds the spawn graph.            |
| `net.bpf.c`       | socket/connect events                      | Used by observation, never to gate or block. |

Build is delegated to the userspace loader via `aya-build` or `libbpf-cargo`
once the first program lands.
