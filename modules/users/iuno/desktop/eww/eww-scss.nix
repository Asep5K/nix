{
  flake.homeModules.ewwbar =
    { config, ... }:
    let
      color = config.theme.palette;
    in
    {
      programs.eww.scssConfig = ''
        * {
            all: unset;
            font-family: "MapleMono", "JetBrainsMono Nerd Font Mono";
            trough {
                min-height: 8px;
                min-width: 60px;
                background-color: ${color.surface1};
                border-radius: 8px;

                highlight {
                    background-color: ${color.text};
                    border-radius: 4px;
                }
            }
        }

        .bar {
            background-color: ${color.base};
            border-radius: 10px;
        }
        .presiden-goblok {
        	&:hover {
        		.clock {color: ${color.lavender};}
        	}
            .clock {
        		transition: color 200ms ease;
                color: ${color.mauve};
        	    font-family: "Monocraft";
        		font-weight: bold;
                font-size: 20px;
            }
        }
        .workspaces {
            padding: 2px 4px;
            border-radius: 10px;
            background-color: ${color.base};

        .ws {
            min-width: 22px;
            padding: 2px 6px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: bold;
            color: ${color.subtext0};
            background-color: transparent;
            transition: all 150ms ease;

            &:hover {
                color: ${color.text};
                background-color: ${color.surface0};
            }

            &.visible {
                color: ${color.text};
            }

            &.active {
                color: ${color.crust};
                background-color: ${color.mauve};
            }
        	}
        }

        .tray {
          margin-right: 15px;

          menu {
            background-color: ${color.base};
            border: 1px solid ${color.mauve};
            border-radius: 8px;
            padding: 4px;

            menuitem {
              padding: 6px 12px;
              border-radius: 6px;
              transition: background-color 120ms ease, color 120ms ease;

              &:first-child {
                color: ${color.subtext1};
                font-size: 0.9em;
                font-family: "Monocraft";
                border-bottom: 1px solid ${color.lavender};
                border-radius: 0;
                margin-bottom: 6px;
                padding-bottom: 8px;
              }

              &:hover {
                background-color: ${color.surface0};
                color: ${color.text};
              }

              &:last-child {
                background-color: ${color.surface0};
                color: ${color.red};

                &:hover {
                  background-color: ${color.surface1};
                  color: ${color.red};
                }
              }
            }
          }

          & > widget {
            border-radius: 6px;
            padding: 2px 4px;
            transition: background-color 120ms ease;

            &:hover {
              background-color: ${color.mauve};
            }
          }
        }
      '';
    };
}
