"""Shell-script form. Lowest-power, lowest-risk."""

PROMPT_TEMPLATE = """\
You are generating a POSIX shell script that performs the following
recurring task. Use only the declared scope; refuse to do anything else.

Task:
{task}

Constraints:
- No network calls.
- Operate only on the paths in the declared scope.
- Exit non-zero on any unexpected condition.
"""
