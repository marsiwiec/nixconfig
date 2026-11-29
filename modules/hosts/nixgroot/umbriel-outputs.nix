{
  # Umbriel output config for nixgroot (see niri-outputs.nix for the niri side).
  # Check names/modes with `umbriel outputs`.
  flake.modules.homeManager.umbriel-outputs-nixgroot = {
    programs.umbriel.settings = {
      output = {
        "DP-1" = {
          mode = "2560x1440@74.924";
        };
        "HDMI-A-2" = {
          enabled = false;
        };
      };

      # Re-attach the NVIDIA dGPU for compute/passthrough, like niri's
      # spawn-at-startup entry. The desktop itself renders on the AMD iGPU.
      general.autostart = [ "sudo nvidia-enable" ];
    };
  };
}
