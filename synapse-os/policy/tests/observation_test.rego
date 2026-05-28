package synapse.observation

test_default_allow if {
    allow with input as {"event": {"sensitivity": "SENSITIVITY_PUBLIC"}}
}

test_secret_denied if {
    not allow with input as {"event": {"sensitivity": "SENSITIVITY_SECRET"}}
}
