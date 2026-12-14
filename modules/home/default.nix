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
      users.iuno.imports = builtins.attrValues self.homeModules;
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
