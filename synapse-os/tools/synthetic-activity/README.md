# synthetic-activity

Generates labeled `ActivityEvent` streams for testing and offline
evaluation. Each scenario produces a stream **plus** the ground-truth
`TaskCandidate`s the miner *should* find, which the mining evaluation
harness compares against.

Built-in scenarios:

| Scenario                | What it simulates                                       |
| ----------------------- | ------------------------------------------------------- |
| `invoice-filing`        | The MVP demo — PDFs in Downloads → Finance/Invoices.    |
| `screenshot-organizer`  | Periodic screenshots renamed and moved.                 |
| `dev-session`           | Editor + terminal interleaved; mostly noise.            |
| `noisy-baseline`        | Random activity to stress the false-positive rate.      |
