# Satu sumber flavor tema: ganti theme.flavor di sini atau di profil user.
# Nilai yang didukung palet: "mocha" atau "latte".
{
  flake.homeModules.palette =
    { lib, config, ... }:
    let
      rawPalettes = removeAttrs (lib.importJSON ./catppuccin.json) [ "version" ];
    in
    {
      options.theme = {
        flavor = lib.mkOption {
          type = lib.types.enum (builtins.attrNames rawPalettes);
          default = "mocha";
        };
        palette = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          readOnly = true;
        };
      };
      config = {
        theme.palette = lib.mapAttrs (_: color: color.hex) rawPalettes.${config.theme.flavor}.colors;
        catppuccin.flavor = config.theme.flavor;
      };
    };
}
