"""LLM-driven generation.

Assembles a prompt from the candidate + retrieved exemplars + form-specific
template, calls the local LLM via the Ollama-compatible API exposed by
`services/llm-runtime`, and returns the raw source.
"""

from __future__ import annotations


def draft(candidate: dict, exemplars: list[dict], form: str) -> bytes:
    """Stub — returns an empty placeholder script."""
    _ = (candidate, exemplars, form)
    return b"# generated agent (stub)\n"
