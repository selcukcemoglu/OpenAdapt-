# Observation policy.
#
# Decides whether a captured ActivityEvent may be enriched and persisted.
# The default is allow-with-redaction; users can tighten per category.
package synapse.observation

import future.keywords.in

default allow := true

# Hard-deny on SECRET sensitivity — defense in depth in case the DLP
# stage in sensor-clipboard misses something.
allow := false if {
    input.event.sensitivity == "SENSITIVITY_SECRET"
}

# A user-overridable denylist of app ids. Empty by default.
denied_apps := []

allow := false if {
    some app
    app in denied_apps
    app == input.event.app_id
}

reason := "secret sensitivity" if not allow
