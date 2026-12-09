{
  flake.homeModules.momoisay =
    { pkgs, ... }:
    let
      momoisay = pkgs.stdenv.mkDerivation {
        pname = "momoisay";
        version = "1.2.0";

        src = pkgs.fetchFromGitHub {
          owner = "Mon4sm";
          repo = "momoisay";
          tag = "v1.2.0";
          hash = "sha256-UVMrpENpcPK5a2mFCUJAogk/pjG0V7jdkEEYNyX6jFU=";
        };

        buildInputs = [ pkgs.ncurses ];

        buildPhase = ''
          runHook preBuild
          $CC -O2 -Wall \
            src/momoisay.c \
            src/art/art.c \
            src/render.c \
            src/speech.c \
            src/extern/cString.c \
            -o momoisay \
            -lncursesw
          runHook postBuild
        '';

        installPhase = ''
          runHook preInstall
          mkdir -p $out/bin
          cp momoisay $out/bin/
          runHook postInstall
        '';
      };
    in
    {
      home.packages = [ momoisay ];
    };
}
