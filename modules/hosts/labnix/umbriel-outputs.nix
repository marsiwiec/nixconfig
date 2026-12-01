{
  flake.modules.homeManager.umbriel-outputs-labnix = {
    programs.umbriel.settings = {
      output = {
        "DP-2" = {
          mode = "3440x1440@159.86";
        };
        "HDMI-A-1" = {
          enabled = false;
        };
      };
    };
  };
}
