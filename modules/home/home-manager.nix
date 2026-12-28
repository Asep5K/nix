{
  self,
  inputs,
  system,
  ...
}:
{
  flake.nixosModules.home-manager = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    # NOTE: syarat HM xdg.portal/dconf (useUserPackages)
    programs.dconf.enable = true;
    environment.pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      extraSpecialArgs = { inherit self inputs system; };
      users = {
        iuno.imports = [ self.homeModules.iuno ];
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
