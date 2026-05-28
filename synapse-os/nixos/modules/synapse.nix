# Top-level Synapse OS module. Imported by every profile.
{ config, lib, pkgs, ... }:
let
  cfg = config.synapse;
in
{
  imports = [
    ./observerd.nix
    ./ui.nix
  ];

  options.synapse = {
    enable = lib.mkEnableOption "Synapse OS control plane";

    user = lib.mkOption {
      type = lib.types.str;
      default = "synapse";
      description = "System user the unprivileged Synapse daemons run as.";
    };

    storePath = lib.mkOption {
      type = lib.types.path;
      default = "/var/lib/synapse";
      description = "Where the encrypted behavioral store lives.";
    };

    pauseObservation = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Global observation kill switch (reflected to the data plane within one event-loop tick).";
    };

    pauseAgents = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Global agent-execution kill switch.";
    };
  };

  config = lib.mkIf cfg.enable {
    users.users.${cfg.user} = {
      isSystemUser = true;
      group = cfg.user;
      home = cfg.storePath;
      createHome = true;
    };
    users.groups.${cfg.user} = { };

    # Daemons are added as systemd services in observerd.nix and the
    # unprivileged-services module (added when the daemons land).
    environment.systemPackages = [ ];
  };
}
