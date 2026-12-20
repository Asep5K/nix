{
  flake.homeModules.alacritty = {
    programs.alacritty = {
      settings = {
        font = {
          normal = {
            family = "Maple Mono NF";
            style = "Regular";
          };
          size = 10;
        };
        cursor.style = {
          shape = "beam";
          blinking = "always";
        };
        mouse.hide_when_typing = true;
        terminal.osc52 = "OnlyCopy";
      };
    };
  };
}
