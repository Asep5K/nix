{ self, inputs, ... }:
{
  flake.nixosModules.home-manager = { pkgs, ... }: {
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
        {
          home = {
            stateVersion = "26.05";
            preferXdgDirectories = true;
            packages = with pkgs; [ procps-ng ];
          };
        }
      ];
    };
  };
}
