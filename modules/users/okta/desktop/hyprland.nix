{
  flake.homeModules.okta = { lib, config, ... }: {
    wayland.windowManager.hyprland = {
      enable = true;
      settings = {
        mod._var = "SUPER";
        terminal._var = if config.programs.foot.server.enable then "footclient" else "foot";
        fileManager._var = "yazi";
        bind =
          let
            inherit (lib.generators) mkLuaInline;
            vimDirections = [
              {
                key = "H";
                til = "left";
              }
              {
                key = "J";
                til = "down";
              }
              {
                key = "K";
                til = "up";
              }
              {
                key = "L";
                til = "right";
              }
            ];
          in
          [
            {
              _args = [
                (mkLuaInline ''mod .. " + Return"'')
                (mkLuaInline "hl.dsp.exec_cmd(terminal)")
              ];
            }
            {
              _args = [
                (mkLuaInline ''mod .. " + E"'')
                (mkLuaInline "hl.dsp.exec_cmd(fileManager)")
              ];
            }
          ]
          ++ map (i: {
            # HJKL
            _args = [
              (mkLuaInline ''mod .. " + ${i.key}"'')
              (mkLuaInline ''hl.dsp.focus({ direction = "${i.til}" })'')
            ];
          }) vimDirections;
      };
    };
  };
}
