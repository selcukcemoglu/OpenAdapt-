"""Sequential pattern mining.

PrefixSpan and SPADE on closed sequential patterns; GSP as a baseline.
At Phase 0 this is a stub — the real implementation lands in Phase 1
behind the eval harness in `eval/mining-eval`.
"""

from __future__ import annotations

from dataclasses import dataclass


@dataclass
class Pattern:
    """A closed sequential pattern with its support count."""

    steps: list[str]
    support: int


def mine(sequences: list[list[str]], min_support: int = 3) -> list[Pattern]:
    """Stub — returns an empty list. Replaced with PrefixSpan in Phase 1."""
    _ = (sequences, min_support)
    return []
