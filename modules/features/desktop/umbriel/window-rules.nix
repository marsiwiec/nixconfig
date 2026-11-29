{
  flake.modules.homeManager.umbriel-window-rules =
    { osConfig, ... }:
    let
      terminalAppId =
        let
          term = osConfig.systemConstants.terminal;
        in
        if term == "footclient" then
          "^(foot|footclient)$"
        else if term == "wezterm" then
          "^org.wezfurlong.wezterm$"
        else
          "^${term}$";
    in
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
          match.title = "^Progress$";
          default_floating = true;
        }
        {
          match.app_id = terminalAppId;
          # niri used a fixed 1200px column on a 2560px output.
          default_scrolling_extent = 0.47;
        }
        {
          match.app_id = "^fiji-Main$";
          default_floating = true;
        }
        {
          match.app_id = "^emacs$";
          default_scrolling_extent = 0.47;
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
