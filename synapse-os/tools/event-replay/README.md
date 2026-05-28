# event-replay

Replays a recorded session through the live pipeline. Used for:

- Reproducing mining bugs deterministically.
- Re-running synthesis against historical candidates after a model swap.
- Walking through the loop in the demo without needing a human to type.

Records are append-only protobuf logs of `ActivityEvent` (one per line).
The replay tool respects timestamps (`--realtime`) or compresses them
(`--fast`).
