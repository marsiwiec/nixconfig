{
  # Shared Noctalia panel IPC data used by every compositor's keybind set.
  # Umbriel adds its bare-Super launcher toggle locally in umbriel/keybinds.nix.
  flake.lib.noctaliaPanel = {
    prefix = [
      "noctalia"
      "msg"
    ];
    # Noctalia's built-in loupe picker (needs wlr-screencopy, which both
    # compositors provide).
    color = [ "color-pick" ];
    lock = [
      "session"
      "lock"
    ];
    wallpaper = [
      "panel-toggle"
      "wallpaper"
    ];
    toggles = {
      "Mod+Space" = [
        "panel-toggle"
        "launcher"
      ];
      "Mod+V" = [
        "panel-toggle"
        "clipboard"
      ];
      "Mod+N" = [
        "panel-toggle"
        "control-center"
      ];
      "Mod+P" = [
        "panel-toggle"
        "noctalia/notes:panel"
      ];
      "Mod+X" = [
        "panel-toggle"
        "session"
      ];
      "Mod+Comma" = [ "settings-toggle" ];
      "Ctrl+Alt+Delete" = [
        "panel-toggle"
        "control-center"
      ];
    };
    screenshots = {
      "Print" = [ "screenshot-fullscreen" ];
      "Mod+Print" = [ "screenshot-region" ];
    };
    hardware = {
      "XF86AudioRaiseVolume" = [ "volume-up" ];
      "XF86AudioLowerVolume" = [ "volume-down" ];
      "XF86AudioMute" = [ "volume-mute" ];
      "XF86AudioMicMute" = [ "mic-mute" ];
      "XF86AudioNext" = [
        "media"
        "next"
      ];
      "XF86AudioPause" = [
        "media"
        "toggle"
      ];
      "XF86AudioPlay" = [
        "media"
        "toggle"
      ];
      "XF86AudioPrev" = [
        "media"
        "previous"
      ];
      "XF86MonBrightnessUp" = [ "brightness-up" ];
      "XF86MonBrightnessDown" = [ "brightness-down" ];
    };
  };
}
