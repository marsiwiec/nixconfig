{
  # ThinkPad TrackPoint tuning for nixpad only. Driver-level
  # sensitivity/speed live in nixpad-laptop via hardware.trackpoint.
  flake.modules.homeManager.nixpad-niri-trackpoint = {
    programs.niri.settings.input.trackpoint = {
      # Classic middle-button scrolling: hold the middle TrackPoint button
      # and push the stick. A plain click still sends a middle click.
      scroll-method = "on-button-down";
      scroll-button = 274; # BTN_MIDDLE
      accel-speed = -0.5;
      # accel-profile: "adaptive" (default) or "flat"
    };
  };
}
