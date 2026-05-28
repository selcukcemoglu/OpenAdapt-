"""Intent clustering: embed each action-sequence, cluster with HDBSCAN.

Embeddings come from `services/llm-runtime` in embedding mode (e.g.
bge-small / nomic-embed-text). Phase 1.
"""

from __future__ import annotations


def cluster(embeddings: list[list[float]]) -> list[int]:
    """Stub — assigns everything to cluster 0."""
    return [0] * len(embeddings)
