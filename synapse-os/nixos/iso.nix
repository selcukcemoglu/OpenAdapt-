# Bootable Synapse OS image. Imports the upstream installation ISO module
# from nixpkgs and layers the Synapse profile on top.
{ pkgs, lib, modulesPath, ... }:
{
  imports = [
    "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix"
  ];

  synapse = {
    enable = true;
    ui.enable = true;
  };

  # Pin a kernel new enough for stable eBPF CO-RE features.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Headless-friendly defaults; a desktop profile will override these.
  services.openssh.enable = lib.mkDefault true;
  networking.firewall.enable = lib.mkDefault true;

  system.stateVersion = "25.05";
}
