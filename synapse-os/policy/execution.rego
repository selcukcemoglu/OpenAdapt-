# Execution gate.
#
# Even with a current Approval, the orchestrator consults this policy
# immediately before dispatching an agent. It can deny based on time of
# day, resource pressure, kill-switch state, or any user-added rule.
package synapse.execution

default allow := true

# Global kill switch — set by `synapsectl pause agents`.
agents_paused := false

allow := false if {
    agents_paused
}

# A network-touching agent (declared allowed_hosts) must use the brokered
# proxy; raw network is never allowed.
allow := false if {
    count(input.manifest.scope.allowed_hosts) > 0
    not input.manifest.scope.uses_broker  # set by orchestrator pre-check
}
