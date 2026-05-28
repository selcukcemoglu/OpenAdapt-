"""Verification gate: static analysis + sandbox dry-run.

Neither step is optional. A draft that fails either cannot reach the
consent UI; it goes back to the synthesizer for a retry or is dropped.
"""

from __future__ import annotations

from dataclasses import dataclass, field


@dataclass
class VerifyResult:
    ok: bool
    static_findings: list[str] = field(default_factory=list)
    dry_run_report: str = ""


def verify(_source: bytes, _manifest: dict) -> VerifyResult:
    """Stub — passes by default. Replaced by Semgrep/Bandit + sandboxed
    dry-run in Phase 2."""
    return VerifyResult(ok=True, dry_run_report="(scaffold: no dry-run yet)")
