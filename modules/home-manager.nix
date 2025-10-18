{ inputs, ... }:
{
  imports = [
    inputs.home-manager.flakeModules.home-manager
  ];

  flake.nixosModules.default = {

    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      # extraSpecialArgs = { inherit self' inputs box; };
      backupFileExtension = "backup";
      overwriteBackup = true;
      verbose = true;
      useGlobalPkgs = true;
      useUserPackages = true;
      users."pancho" = inputs.copito.homeModules.default;
    };
  };
}
