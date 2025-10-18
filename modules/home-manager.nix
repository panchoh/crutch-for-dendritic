{
  inputs,
  ...
}:
{
  imports = [
    inputs.home-manager.flakeModules.home-manager
  ];

  flake.nixosModules.default =
    {
      self,
      inputs,
      box,
      ...
    }:
    {
      imports = [
        inputs.home-manager.nixosModules.home-manager
      ];

      assertions = [
        {
          assertion = box.userName != "";
          message = "userName not defined.";
        }
      ];

      home-manager = {
        extraSpecialArgs = { inherit self inputs box; };
        backupFileExtension = "backup";
        overwriteBackup = true;
        verbose = true;
        useGlobalPkgs = true;
        useUserPackages = true;
        users.${box.userName}.imports = [
          inputs.copito.homeModules.default
        ]
        ++ box.extraHomeModules;
      };
    };
}
