# Generation templates

Scaffolds the synthesizer fills in when generating a new agent. One
template per `Form`. Keeping the structural shell in code (rather than
prompted at generation time) constrains the LLM's output, shrinks the
search space, and makes the static-analysis step easier.
