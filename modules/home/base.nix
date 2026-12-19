{
  flake.homeModules.base = { pkgs, ... }: {
    home = {
      stateVersion = "26.05";
      preferXdgDirectories = true;
      packages = with pkgs; [ procps-ng ];
    };
  };
}
