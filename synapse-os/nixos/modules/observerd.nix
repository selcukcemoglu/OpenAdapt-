# `synapse-observerd` systemd unit.
#
# Only privileged daemon in Synapse OS. Holds CAP_BPF + CAP_PERFMON and
# nothing else — explicitly dropping ambient capabilities and protecting
# the kernel surface with systemd's hardening options.
{ config, lib, pkgs, ... }:
let
  cfg = config.synapse;
in
{
  config = lib.mkIf cfg.enable {
    systemd.services.synapse-observerd = {
      description = "Synapse OS — privileged eBPF observer";
      wantedBy = [ "multi-user.target" ];
      after = [ "local-fs.target" ];

      serviceConfig = {
        # Placeholder: ExecStart is wired up when the crate is buildable
        # via Nix.
        ExecStart = "${pkgs.coreutils}/bin/true";
        Type = "simple";
        Restart = "on-failure";

        # Capability hardening — the only two we need.
        AmbientCapabilities = [ "CAP_BPF" "CAP_PERFMON" ];
        CapabilityBoundingSet = [ "CAP_BPF" "CAP_PERFMON" ];
        NoNewPrivileges = true;

        # systemd hardening
        ProtectSystem = "strict";
        ProtectHome = true;
        PrivateTmp = true;
        ProtectKernelTunables = true;
        ProtectKernelModules = true;
        ProtectControlGroups = true;
        RestrictAddressFamilies = [ "AF_UNIX" ];   # UDS only — no network
        LockPersonality = true;
        MemoryDenyWriteExecute = true;
        SystemCallArchitectures = "native";
      };
    };
  };
}
