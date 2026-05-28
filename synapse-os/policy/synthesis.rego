# Synthesis eligibility.
#
# A TaskCandidate is eligible for agent generation only if its support and
# confidence pass user-configurable floors. Surfacing few, high-confidence
# candidates protects against consent fatigue (risk #8).
package synapse.synthesis

default allow := false

support_floor := 0.05
confidence_floor := 0.7

allow if {
    input.candidate.support >= support_floor
    input.candidate.confidence >= confidence_floor
}
