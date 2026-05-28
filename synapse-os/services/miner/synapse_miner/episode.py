"""Episode segmentation.

Splits the event stream into episodes via:
  * idle-gap detection (configurable gap threshold)
  * semantic-boundary detection (embedding distance jump)

Phase 1.
"""

from __future__ import annotations


def segment(events: list[dict], idle_gap_s: float = 30.0) -> list[list[dict]]:
    """Stub — single-episode passthrough."""
    _ = idle_gap_s
    return [events] if events else []
