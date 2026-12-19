{ inputs, ... }:
{
  flake.nixosModules.nix = {
    nixpkgs = {
      overlays = [ inputs.asep5k.overlays.default ];
      config.allowUnfreePackages = [ "sklauncher" ];
    };

    nix.settings = {
      http-connections = 0; # No limit

      experimental-features = [
        "nix-command"
        "flakes"
      ];

      substituters = [ "https://asep5k.cachix.org" ];
      trusted-public-keys = [ "asep5k.cachix.org-1:4pC8rC3IodS1JdfTPfTu7HeAY82SCzpP2XpEzr8Eb3o=" ];
      auto-optimise-store = true;
    };
  };
}
