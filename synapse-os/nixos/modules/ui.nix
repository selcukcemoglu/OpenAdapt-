# Optional Synapse OS dashboard / consent UI as a user-session service.
{ config, lib, pkgs, ... }:
let
  cfg = config.synapse;
in
{
  options.synapse.ui.enable = lib.mkEnableOption "Synapse OS user-facing dashboard and consent UI";

  config = lib.mkIf (cfg.enable && cfg.ui.enable) {
    # User-session unit added once ui/dashboard is buildable.
  };
}
