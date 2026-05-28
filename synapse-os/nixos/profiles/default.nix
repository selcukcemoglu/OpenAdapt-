# NixOS configurations exposed via flake.outputs.nixosConfigurations.
{ nixpkgs, self, ... }:
let
  system = "x86_64-linux";
  modules = import ../modules;
in
{
  # `nix build .#nixosConfigurations.synapse-iso.config.system.build.isoImage`
  synapse-iso = nixpkgs.lib.nixosSystem {
    inherit system;
    modules = [
      ../iso.nix
      modules.synapse
    ];
  };
}
