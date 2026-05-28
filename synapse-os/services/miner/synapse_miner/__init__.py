"""Pattern miner for Synapse OS.

Consumes EnrichedEvent from the bus / store, segments into episodes, mines
recurring closed sequences, clusters by intent, updates the behavior graph,
and emits TaskCandidate objects for the synthesizer.
"""

__version__ = "0.0.0"
