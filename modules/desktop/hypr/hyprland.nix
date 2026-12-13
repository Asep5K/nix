{
  flake.nixosModules.hyprland = {
    programs.hyprland.enable = true;
  };
  flake.homeModules.hyprland = { osConfig, lib, ... }: {
    wayland.windowManager.hyprland = {
      enable = osConfig.programs.hyprland.enable;
      settings = {
        mod._var = "SUPER";
        terminal._var = "footclient";
        bind =
          let
            inline = lib.mkLuaInline;
          in
          [
            {
              _args = [
                (inline "mod ... \"+ C\"")
                (inline "hl.dsp.window.close()")
                { locked = true; }
              ];
            }
            {
              _args = [
                (inline "mod ... \"+ RETURN\"")
                (inline "hl.dsp.exec_cmd(terminal)")
              ];
            }
          ];
      };
    };
  };
}
