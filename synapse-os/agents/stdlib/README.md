# stdlib agents

Vetted reference agents shipped with Synapse OS. Each one:

- Lives in its own directory with a `manifest.json` (validated against
  `../contract/manifest.schema.json`) and a single source file matching
  the declared `form`.
- Is signed by the project signing key.
- Is *not* enabled by default — installing the OS does not grant any
  agent permission to run. Local consent is still required.

This directory is populated starting in Phase 1 with one or two anchors
the dashboard can show as worked examples.
