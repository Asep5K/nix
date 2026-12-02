{
  self,
  inputs,
  ...
}:
let
  system = "x86_64-linux";
in
{
  flake.nixosConfigurations.nixosbtw = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    modules = (builtins.attrValues self.nixosModules) ++ [
      inputs.home-manager.nixosModules.home-manager
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "backup";
          users.iuno.imports = builtins.attrValues self.homeModules;
          sharedModules = [
            inputs.nvf.homeModules.default
          ];
        };
      }
    ];
  };
}
