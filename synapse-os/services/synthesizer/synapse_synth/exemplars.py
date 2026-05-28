"""Retrieves past approved agents whose candidates resembled this one,
used as few-shot exemplars in the generation prompt.
"""

from __future__ import annotations


def retrieve(candidate: dict, k: int = 3) -> list[dict]:
    """Stub — no exemplars in Phase 0."""
    _ = (candidate, k)
    return []
