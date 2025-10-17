{ self, inputs, ... }:
{
  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit self inputs;
      box = builtins.head inputs.copito.lib.boxen;
    };
    modules = [
      inputs.copito.nixosModules.default
    ]
    ++ [
      ./_home-manager.nix
    ];
  };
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
