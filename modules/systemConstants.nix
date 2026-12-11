# Declares a top-level option that is used in other modules.
{ self, ... }:
{
  flake.modules.generic.systemConstants =
    { config, lib, ... }:
    {
      options.systemConstants = {
        username = lib.mkOption {
          type = lib.types.str;
          default = "msiwiec";
        };
        wallpaperDir = lib.mkOption {
          type = lib.types.path;
          default = "${self}/assets/wallpapers";
        };
        iconDir = lib.mkOption {
          type = lib.types.path;
          default = "${self}/assets/icons";
        };
        avatar = lib.mkOption {
          type = lib.types.path;
          default = "${self}/assets/avatars/neuron.png";
        };
        terminal = lib.mkOption {
          type = lib.types.str;
          default = "footclient";
        };
        terminalAppId = lib.mkOption {
          type = lib.types.str;
          default =
            let
              term = config.systemConstants.terminal;
            in
            if term == "footclient" then
              "^(foot|footclient)$"
            else if term == "wezterm" then
              "^org.wezfurlong.wezterm$"
            else
              "^${term}$";
        };
        browser = lib.mkOption {
          type = lib.types.str;
          default = "firefox";
        };
        filemanager = lib.mkOption {
          type = lib.types.str;
          default = "luciole";
        };
        nixConfigDir = lib.mkOption {
          type = lib.types.str;
          default = "/home/${config.systemConstants.username}/nixconfig";
        };
      };
    };
}
