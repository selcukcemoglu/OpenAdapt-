"""Candidate scoring.

Combines support, sequence confidence, and an estimated time saved per
execution into the `TaskCandidate` fields read by the dashboard.
"""

from __future__ import annotations

from dataclasses import dataclass


@dataclass
class Score:
    support: float
    confidence: float
    est_time_saved_s: float

    def above_floor(self, support_floor: float = 0.05, confidence_floor: float = 0.7) -> bool:
        return self.support >= support_floor and self.confidence >= confidence_floor
