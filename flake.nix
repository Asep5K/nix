{
  description = "No description lol.";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    import-tree.url = "github:denful/import-tree";
    flake-parts.url = "github:hercules-ci/flake-parts";
    catppuccin = {
      url = "github:catppuccin/nix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    asep5k = {
      url = "github:Asep5K/nur-packages";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    my-nvim = {
      url = "git+https://codeberg.org/Asep5K/nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs@{
      flake-parts,
      home-manager,
      import-tree,
      git-hooks,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        git-hooks.flakeModule
        home-manager.flakeModules.home-manager
        (import-tree ./modules)
      ];

      systems = [ "x86_64-linux" ];

      perSystem = { pkgs, config, ... }: {
        pre-commit.settings.hooks = {
          nixfmt.enable = true;
          deadnix.enable = true;
          statix.enable = true;
        };

        devShells.default = pkgs.mkShellNoCC {
          packages = config.pre-commit.settings.enabledPackages;

          shellHook = config.pre-commit.shellHook;
        };
      };
    };
}
