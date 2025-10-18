{ self, inputs, ... }:
{
  imports = [
    inputs.home-manager.flakeModules.home-manager
  ];

  flake.nixosModules.default = {

    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      extraSpecialArgs = {
        inherit self inputs;
        box = (builtins.head inputs.copito.lib.boxen);
      };
      backupFileExtension = "backup";
      overwriteBackup = true;
      verbose = true;
      useGlobalPkgs = true;
      useUserPackages = true;
      users."pancho".imports = [
        inputs.copito.homeModules.default
      ]
      ++ (builtins.head inputs.copito.lib.boxen).extraHomeModules;
    };
  };
}
