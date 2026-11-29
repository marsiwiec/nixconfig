{
  lib,
  ...
}:
let
  # Noctalia panel parameters. `prefix` is prepended to every panel IPC call,
  # so a bind's argv is stored without its shell-specific prefix.
  prefix = [
    "noctalia"
    "msg"
  ];
  color = [
    "hyprpicker"
    "-a"
  ];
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
in
{
  # Noctalia keybind set for niri.
  flake.modules.homeManager.niri-keybinds =
    { osConfig, ... }:
    let
      terminal = osConfig.systemConstants.terminal;
      browser = osConfig.systemConstants.browser;
      filemanager = osConfig.systemConstants.filemanager;
      panelSpawn = argv: {
        action.spawn = prefix ++ argv;
      };
      panelSpawnLocked = argv: (panelSpawn argv) // { allow-when-locked = true; };

      commonBinds = {
        "Mod+Return".action.spawn = [ terminal ];
        "Mod+Shift+Return".action.spawn = [ browser ];
        "Mod+W".action.spawn = [ filemanager ];

        "Mod+Shift+Backslash".action.show-hotkey-overlay = [ ];
        "Mod+Q".action.close-window = [ ];
        "Mod+Escape".action.close-window = [ ];
        "Mod+F".action.fullscreen-window = [ ];
        "Mod+Shift+F".action.maximize-window-to-edges = [ ];
        "Mod+Shift+V".action.toggle-window-floating = [ ];
        "Mod+Shift+Print".action.expand-column-to-available-width = [ ];
        "Mod+Period".action.switch-preset-column-width = [ ];
        "Mod+Shift+E".action.quit = [ ];
        "Mod+O".action.toggle-overview = [ ];

        "Mod+1".action.focus-workspace = 1;
        "Mod+2".action.focus-workspace = 2;
        "Mod+3".action.focus-workspace = 3;
        "Mod+4".action.focus-workspace = 4;
        "Mod+5".action.focus-workspace = 5;
        "Mod+6".action.focus-workspace = 6;

        "Mod+Shift+1".action.move-column-to-workspace = 1;
        "Mod+Shift+2".action.move-column-to-workspace = 2;
        "Mod+Shift+3".action.move-column-to-workspace = 3;
        "Mod+Shift+4".action.move-column-to-workspace = 4;
        "Mod+Shift+5".action.move-column-to-workspace = 5;
        "Mod+Shift+6".action.move-column-to-workspace = 6;

        "Mod+MouseMiddle".action.maximize-column = [ ];
        "Mod+Shift+C".action.center-window = [ ];
        "Mod+Shift+Comma".action.set-column-width = "-10%";
        "Mod+Shift+Period".action.set-column-width = "+10%";
        "Mod+Shift+Semicolon".action.set-window-height = "+10%";
        "Mod+Shift+Slash".action.set-window-height = "-10%";
        "Mod+J".action.consume-or-expel-window-left = [ ];
        "Mod+Semicolon".action.consume-or-expel-window-right = [ ];

        "Mod+Shift+Left".action.focus-column-left = [ ];
        "Mod+Shift+Right".action.focus-column-right = [ ];
        "Mod+Shift+Down".action.focus-window-or-workspace-down = [ ];
        "Mod+Shift+Up".action.focus-window-or-workspace-up = [ ];

        "Mod+WheelScrollLeft".action.focus-workspace-up = [ ];
        "Mod+WheelScrollRight".action.focus-workspace-down = [ ];
        "Mod+WheelScrollDown".action.focus-column-right = [ ];
        "Mod+WheelScrollUp".action.focus-column-left = [ ];
        "Mod+Shift+WheelScrollDown".action.swap-window-right = [ ];
        "Mod+Shift+WheelScrollUp".action.swap-window-left = [ ];
        "Mod+Ctrl+F".action.move-column-to-first = [ ];
        "Mod+Ctrl+L".action.move-column-to-last = [ ];
      };

      panelBinds =
        (lib.mapAttrs (_: argv: panelSpawn argv) toggles)
        // (lib.mapAttrs (_: argv: panelSpawn argv) screenshots)
        // {
          "Mod+Y" = panelSpawn wallpaper;
          "Mod+C".action.spawn = color;
          "Mod+Alt+L" = panelSpawnLocked lock;
        }
        // (lib.mapAttrs (_: argv: panelSpawnLocked argv) hardware);
    in
    {
      programs.niri.settings.binds = commonBinds // panelBinds;
    };
}
