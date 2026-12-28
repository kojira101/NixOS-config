{ config, pkgs, inputs, ... }:
{
  programs.niri.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
  };

  home-manager.users.Sisyphus = { config, ... }: {
    imports = [ inputs.niri.homeModules.niri ];

    programs.niri.settings = {
      input = {
        keyboard.xkb.layout = "us";
        touchpad.tap = true;
      };

      outputs."eDP-1" = {
        scale = 1.0;
      };

      layout = {
        gaps = 16;
        center-focused-column = "never";
        preset-column-widths = [
          { proportion = 0.33333; }
          { proportion = 0.5; }
          { proportion = 0.66667; }
        ];
      };

      spawn-at-startup = [
        { command = [ "waybar" ]; }
      ];

      binds = with config.lib.niri.actions; {
        "Mod+Return".action = spawn "alacritty";
        "Mod+D".action = spawn "fuzzel";
        "Mod+Q".action = close-window;
        "Mod+Left".action = focus-column-left;
        "Mod+Right".action = focus-column-right;
        "Mod+Shift+Left".action = move-column-left;
        "Mod+Shift+Right".action = move-column-right;
        "Mod+1".action = focus-workspace 1;
        "Mod+2".action = focus-workspace 2;
        "Mod+Shift+E".action = quit;
      };
    };
  };
}
