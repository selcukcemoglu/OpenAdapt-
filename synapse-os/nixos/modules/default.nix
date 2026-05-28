# NixOS modules for Synapse OS.
#
# These plug the Synapse control plane into a NixOS configuration. Users
# enable parts of the stack via `synapse.enable*` options; the daemons
# are run under systemd, the observerd with only CAP_BPF + CAP_PERFMON.
{
  synapse = ./synapse.nix;
  observerd = ./observerd.nix;
  ui = ./ui.nix;
}
