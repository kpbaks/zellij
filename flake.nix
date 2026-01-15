{
  description = "Terminal workspace with batteries included";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # TODO: use overlay to get access to rustc 1.92 as the project requires it.
    # and only version 1.91.1 is in nixpkgs-unstable as of Thu Jan 15 10:05:52 PM CET 2026
    # TODO: how do you overlay nixpkgs when using flake.parts?
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [ ];
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      perSystem =
        {
          config,
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        {
          devShells.default = pkgs.mkShell {
            packages = with pkgs; [ ];
            env = { };
            shellHook = "";
            inputsFrom = [ config.packages.default ];
          };

          packages.default = pkgs.callPackage ./nix/package.nix { };
        };
    };
}
