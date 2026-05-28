"""Form selection: shell vs python vs langgraph.

Heuristics (Phase 2):
  * pure file/process moves -> SHELL
  * anything requiring parsing, logic, or APIs -> PYTHON
  * multi-step / branching / tool-use -> LANGGRAPH
"""

from __future__ import annotations

from enum import Enum


class Form(Enum):
    SHELL = "shell"
    PYTHON = "python"
    LANGGRAPH = "langgraph"


def select_form(candidate: dict) -> Form:
    """Stub — always returns PYTHON for now."""
    _ = candidate
    return Form.PYTHON
