{
  flake.homeModules.ewwbar = {
    programs.eww = {
      systemd.enable = true;
      enable = true;
      yuckConfig = ''
        (defvar clock-hover false)
        (defwidget clock []
                (eventbox :class "presiden-goblok"
                          :tooltip "presiden-goblok"
        				          :onhover "''${EWW_CMD} update clock-hover=true"
        				          :onhoverlost "''${EWW_CMD} update clock-hover=false"
                          (label :text  {clock-hover ? "''${formattime(EWW_TIME, "%H:%M:%S")}" : "Presiden Goblok"} :class "clock")
                          )
                )

        (defpoll workspaces-poll :interval "1s" :type "json" :initial `[]` `niri msg -j workspaces | jq 'sort_by(.idx)'`)
        (defwidget workspaces []
                   (box :class "workspaces"
                        :orientation "h"
                        :spacing 4
                        :valign "center"
        				        :halign "start"
                        (for ws in workspaces-poll
                             (button :class "ws ''${ws.is_focused ? 'active' : ws.is_active ? 'visible' : ""}"
                                     :onclick "niri msg action focus-workspace ''${ws.idx}"
                                     :tooltip "workspace ''${ws.idx}"
        							               {ws.idx}
                                )
                             )
                        )
                   )

        (defwidget tray[]
                   (systray :class "tray"
                            :orientation "h"
        					          :halign "end"
                            :spacing 8
                            :icon-size 18
                            ;:prepend-new false
                            )
                   )

        (defwindow bar []
            :monitor 0
            :stacking "fg"
            :exclusive true
            :namespace "bar"
            :geometry (geometry :anchor "bottom center"
                                :height 30
                                :width "80.5%"
                                :y 0
                                :x 0
                                )
            (centerbox :orientation "h"
                       :class "bar"
        			         (workspaces)
                       (clock)
        			         (tray)
        			   )
        			)
      '';
    };
  };
}
