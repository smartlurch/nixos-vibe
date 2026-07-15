{ pkgs, ... }:

{
  programs.niri = {
    enable = true;
    settings = {
      spawn-at-startup = [
        { command = [ "noctalia" ]; }
      ];

      input = {
        keyboard = {
          xkb = {
            layout = "us";
            variant = "";
          };
        };

        touchpad = {
          tap = true;
          natural-scroll = true;
          dwt = true;
        };
      };

      layout = {
        gap = 8;
        border = {
          enable = true;
          width = 2;
          active = {
            color = "rgba(89, 135, 219, 0.9)";
            gradient = { };
          };
          inactive = {
            color = "rgba(128, 128, 128, 0.4)";
            gradient = { };
          };
        };
      };

      window-rule = [
        {
          match = [ { app-id = "^dev\\.noctalia\\.Noctalia$"; } ];
          open-floating = true;
          default-column-width = { fixed = 1080; };
          default-window-height = { fixed = 920; };
        }
      ];

      layer-rule = [
        {
          match = [ { namespace = "^noctalia-backdrop"; } ];
          place-within-backdrop = true;
        }
        {
          match = [ { namespace = "^noctalia-wallpaper"; } ];
          place-within-backdrop = true;
        }
      ];

      binds = {
        "Mod+Space".action.spawn-sh = "noctalia msg panel-toggle launcher";
        "Mod+S".action.spawn-sh = "noctalia msg panel-toggle control-center";
        "Mod+Comma".action.spawn-sh = "noctalia msg settings-toggle";

        "XF86AudioRaiseVolume".action.spawn-sh = "noctalia msg volume-up";
        "XF86AudioLowerVolume".action.spawn-sh = "noctalia msg volume-down";
        "XF86AudioMute".action.spawn-sh = "noctalia msg volume-mute";
        "XF86MonBrightnessUp".action.spawn-sh = "noctalia msg brightness-up";
        "XF86MonBrightnessDown".action.spawn-sh = "noctalia msg brightness-down";
      };

      debug = {
        honor-xdg-activation-with-invalid-serial = true;
      };
    };
  };
}
