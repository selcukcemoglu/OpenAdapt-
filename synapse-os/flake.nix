{
  description = "Synapse OS — an AI-native, on-device Linux distribution.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
    in
    flake-utils.lib.eachSystem systems (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        # `nix develop` — reproducible dev environment.
        devShells.default = pkgs.mkShell {
          name = "synapse-os-dev";
          packages = with pkgs; [
            # Build orchestration
            just
            git

            # Rust toolchain
            rustc
            cargo
            rustfmt
            clippy
            rust-analyzer

            # Protobuf
            buf
            protobuf

            # Python (services/)
            python311
            python311Packages.pip
            python311Packages.virtualenv
            ruff

            # Policy
            open-policy-agent

            # eBPF tooling (Phase 0)
            clang
            llvmPackages.libllvm
            elfutils
            zlib
            bpftools
            libbpf

            # Sandbox tooling
            bubblewrap

            # Local LLM runtime (Phase 2)
            # llama-cpp  # uncomment when packaging is wired in services/llm-runtime

            # Misc
            pkg-config
            openssl
          ];

          shellHook = ''
            echo "Synapse OS dev shell — run 'just' for the task list."
          '';
        };

        # `nix build .#docs` etc. will be added per-package as crates land.
        packages = { };
      })
    // {
      # NixOS profiles & ISO live under nixos/.
      nixosModules = import ./nixos/modules;
      nixosConfigurations = import ./nixos/profiles { inherit nixpkgs self; };
    };
}
