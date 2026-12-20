{ self, inputs, ... }:
{
  flake.nixosModules.home-manager = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      users = {
        iuno.imports = [ self.homeModules.iuno ];
        okta.imports = [ self.homeModules.okta ];
      };

      sharedModules = [
        inputs.nvf.homeModules.default
        inputs.nix-index-database.homeModules.default
        inputs.asep5k.homeModules.default
        inputs.catppuccin.homeModules.catppuccin
        self.homeModules.base
      ];
    };
  };
}
