{
  flake.modules.homeManager.umbriel-window-rules =
    { osConfig, ... }:
    {
      # Translated from niri/window-rules.nix. Rules combine in order, with
      # later values overriding earlier ones.
      programs.umbriel.settings.window_rule = [
        {
          # Blur transparent windows over the cached wallpaper blur.
          blur = true;
          blur_optimized = true;
        }
        {
          match.app_id = "^dev.noctalia.Noctalia$";
          default_floating = true;
          default_floating_size_px = {
            width = 1080;
            height = 920;
          };
        }
        {
          # Global-shortcut editor opened by xdg-desktop-portal-umbriel.
          match.app_id = "^dev.noctalia.UmbrielShortcuts$";
          default_floating = true;
          default_floating_size_px = {
            width = 940;
            height = 640;
          };
        }
        {
          match.title = "^Progress$";
          default_floating = true;
        }
        {
          match.app_id = osConfig.systemConstants.terminalAppId;
          # Match niri's fixed 1200 px column across all outputs.
          default_scrolling_extent_px = 1200;
        }
        {
          match.app_id = "^fiji-Main$";
          default_floating = true;
        }
        {
          match.app_id = "^emacs$";
          default_scrolling_extent_px = 1200;
        }
        {
          match.title = "^File Operation Progress$";
          default_floating = true;
        }
        {
          match = {
            app_id = "^firefox$";
            title = "^Picture-in-Picture$";
          };
          default_floating = true;
          default_position = {
            x = 8;
            y = 8;
            anchor = "bottom_right";
          };
        }
        {
          match.app_id = "^Spotify$";
          default_maximize = true;
        }
      ];
    };
}
