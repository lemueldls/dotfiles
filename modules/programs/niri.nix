{
  lib,
  inputs,
  pkgs,
  ...
}:
{
  programs.niri = {
    enable = true;
    package = pkgs.niri-unstable;

    settings = {
      input = {
        keyboard = {
          numlock = true;
        };

        touchpad = {
          tap = true;
          natural-scroll = true;
        };

        focus-follows-mouse.enable = false;
        workspace-auto-back-and-forth = true;
      };

      switch-events = {
        lid-close.action.spawn = [
          "noctalia"
          "msg"
          "session"
          "lock-and-suspend"
        ];
      };

      layout = {
        gaps = 16;
        # center-focused-column = "never";
        background-color = "transparent";

        preset-column-widths = [
          { proportion = 0.33333; }
          { proportion = 0.5; }
          { proportion = 0.66667; }
        ];
      };

      window-rules = [
        {
          geometry-corner-radius = {
            top-left = 8.0;
            top-right = 8.0;
            bottom-right = 8.0;
            bottom-left = 8.0;
          };
          clip-to-geometry = true;
        }

        {
          matches = [ { app-id = "steam"; } ];
          excludes = [ { title = "^[Ss]team$"; } ];
          open-floating = true;
        }
        {
          matches = [
            {
              app-id = "steam";
              title = "^notificationtoasts_\\d+_desktop$";
            }
          ];
          default-floating-position = {
            x = 10;
            y = 10;
            relative-to = "bottom-right";
          };
          open-focused = false;
        }
      ];

      prefer-no-csd = true;
      # screenshot-path = null;

      environment = {
        QT_QPA_PLATFORM = "wayland";
        QT_QPA_PLATFORMTHEME = "qt6ct";
        QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
        QT_AUTO_SCREEN_SCALE_FACTOR = "1";

        ELECTRON_OZONE_PLATFORM_HINT = "wayland";

        XDG_CURRENT_DESKTOP = "niri";
        XDG_SESSION_TYPE = "wayland";

        # DMS_DISABLE_POLKIT = "1";
      };

      cursor = {
        theme = "Qogir";
        size = 24;
      };

      # debug = {
      #   honor-xdg-activation-with-invalid-serial = [ ];
      # };

      hotkey-overlay = {
        skip-at-startup = true;
      };
    };
  };

  # programs.noctalia = {
  #   enable = true;

  #   settings = {
  #     shell.polkit_agent = true;
  #   };
  # };

  programs.dank-material-shell = {
    enable = true;

    niri = {
      # enableKeybinds = true;
      enableSpawn = true;
    };

    # plugins = {
    #   dankBatteryAlerts.enable = true;
    #   dockerManager.enable = true;

    #   mediaPlayer = {
    #     enable = true;
    #   };
    # };
  };
}
