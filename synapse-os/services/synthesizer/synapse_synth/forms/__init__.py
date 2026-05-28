"""Generation templates per target form.

Each module exports a `template(candidate, exemplars) -> str` returning the
prompt scaffold. Keeping the form-specific structure here (rather than in
generate.py) constrains the LLM and shrinks the search space.
"""
