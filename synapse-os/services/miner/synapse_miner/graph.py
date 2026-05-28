"""Behavior-graph writer.

Inserts and reinforces `action → context → outcome` edges in the SQLite
graph schema (recursive-CTE friendly). The Rust `store` crate owns the
schema; this module is the Python writer used by the miner.
"""

from __future__ import annotations


def upsert_edge(from_id: str, to_id: str, context: str, weight: float = 1.0) -> None:
    """Stub — wired up when `store` exposes its UDS API."""
    _ = (from_id, to_id, context, weight)
