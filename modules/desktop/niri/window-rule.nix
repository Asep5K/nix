{
  flake.homeModules.niri = {
    wayland.windowManager.niri.settings = {
      _children = [
        {
          window-rule._children = [
            {
              match._props = {
                app-id = "btop";
                title = "btop";
              };
            }
            { open-floating = true; }
          ];
        }
      ];
    };
  };
}
