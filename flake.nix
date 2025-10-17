{
  description = "Exploratory creation of a flake-parts driven flake.";

  inputs = {
    flake-parts.url = "flake-parts";
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager.url = "home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{ flake-parts, home-manager, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        home-manager.flakeModules.home-manager
        ./nixos.nix
      ];
      systems = [
        "x86_64-linux"
      ];
    };
}
