{
  description = "Exploratory creation of a flake-parts driven flake.";

  inputs = {
    systems.url = "github:nix-systems/default-linux";
    flake-parts.url = "flake-parts";
    import-tree.url = "github:vic/import-tree";
    nixpkgs.url = "nixpkgs/nixos-unstable";
    home-manager.url = "home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      systems,
      flake-parts,
      import-tree,
      home-manager,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import systems;
      imports = [
        home-manager.flakeModules.home-manager
      ]
      ++ [ (import-tree ./modules) ];
    };
}
