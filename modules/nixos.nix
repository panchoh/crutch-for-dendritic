{
  self,
  inputs,
  ...
}:
let
  inherit (self.inputs.nixpkgs.lib.attrsets) nameValuePair;
  inherit (self.inputs.nixpkgs.lib) nixosSystem;

  mkSystem =
    box:
    nameValuePair box.hostName (nixosSystem {
      specialArgs = { inherit self inputs box; };
      modules = [
        self.nixosModules.default
        inputs.copito.nixosModules.default
        (
          { inputs, ... }:
          {
            disabledModules = [
              (inputs.copito.outPath + "/modules/traits/services/home-manager/os/home-manager.nix")
            ];
          }
        )
      ]
      ++ box.extraModules;
    });

  nixosConfigurations = self.lib.boxen |> map mkSystem |> builtins.listToAttrs;
in
{
  flake.nixosConfigurations = nixosConfigurations;
}

# TODO: implement mightyiam’s model:
# # mightyiam/infra/modules/configurations/nixos.nix:
#
# { lib, config, ... }:
# {
#   options.configurations.nixos = lib.mkOption {
#     type = lib.types.lazyAttrsOf (
#       lib.types.submodule {
#         options.module = lib.mkOption {
#           type = lib.types.deferredModule;
#         };
#       }
#     );
#   };

#   config.flake = {
#     nixosConfigurations = lib.flip lib.mapAttrs config.configurations.nixos (
#       name: { module }: lib.nixosSystem { modules = [ module ]; }
#     );

#     checks =
#       config.flake.nixosConfigurations
#       |> lib.mapAttrsToList (
#         name: nixos: {
#           ${nixos.config.nixpkgs.hostPlatform.system} = {
#             "configurations/nixos/${name}" = nixos.config.system.build.toplevel;
#           };
#         }
#       )
#       |> lib.mkMerge;
#   };
# }
