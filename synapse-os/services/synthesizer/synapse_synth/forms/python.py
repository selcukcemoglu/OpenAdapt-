"""Python form. The MVP target — used when the task needs date parsing,
path logic, or any structured manipulation."""

PROMPT_TEMPLATE = """\
You are generating a single Python 3.11 script. The script receives a
read-only Context as JSON on stdin and must emit a structured Result as
JSON on stdout. Side effects are permitted only inside the declared
scope. Refuse and emit an EscalationRequest if more scope is needed.

Task:
{task}

Scope (declared in the manifest):
  fs_read:  {fs_read}
  fs_write: {fs_write}
  network:  DENIED

Examples (past approved agents):
{exemplars}
"""
