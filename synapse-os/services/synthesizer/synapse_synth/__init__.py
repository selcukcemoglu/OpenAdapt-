"""Agent synthesizer for Synapse OS.

Pipeline:
    TaskCandidate
      -> planner.select_form
      -> exemplars.retrieve  (past approved agents that look similar)
      -> generate.draft      (local LLM call)
      -> verify.{static, dry_run}
      -> AgentDraft  (handed to the consent UI)

A draft is *never* persisted as an enabled agent; only an Approval bound
to its manifest hash promotes it to the registry.
"""

__version__ = "0.0.0"
