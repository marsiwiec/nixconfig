{
  inputs,
  ...
}:
{
  flake.modules = {
    nixos.labnix =
      {
        config,
        pkgs,
        ...
      }:
      {
        home-manager.sharedModules = [
          inputs.self.modules.homeManager.niri-outputs-labnix
          inputs.self.modules.homeManager.umbriel-outputs-labnix
        ];
        imports =
          with inputs.self.modules.nixos;
          [
            host-common
            default-settings
            labnix-filesystem
            msiwiec
          ]
          ++ [
            (inputs.self.factory.llamaCpp "rocm")
          ];
        networking.hostName = "labnix";
        # Force deep (S3) sleep instead of s2idle.  AMD Phoenix APUs fail to
        # reinitialise the display panel on resume from s2idle.
        #
        # SuspendState must be one of the states listed in /sys/power/state
        # ("freeze", "mem", "disk").  "deep" is not valid there: it made logind
        # report CanSuspend=na, so every `systemctl suspend` silently failed and
        # the machine never slept.  The s2idle-vs-deep choice belongs in
        # MemorySleepMode.
        systemd.sleep.settings.Sleep = {
          SuspendState = "mem";
          MemorySleepMode = "deep";
        };
        stylix = {
          image = "${config.systemConstants.wallpaperDir}/star_wars.png";
          base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-frappe.yaml";
        };
      };
  };
}
