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
    "Mod" = [
      "panel-toggle"
      "launcher"
    ];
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
  # Toggle-style keys must not repeat while held.
  hardwareNoRepeat = [
    "XF86AudioMute"
    "XF86AudioMicMute"
    "XF86AudioPause"
    "XF86AudioPlay"
  ];
in
{
  # Full Umbriel keybind set. Defining [keybinds] replaces Umbriel's built-in
  # set, so this must stay complete.
  flake.modules.homeManager.umbriel-keybinds =
    { osConfig, ... }:
    let
      terminal = osConfig.systemConstants.terminal;
      browser = osConfig.systemConstants.browser;
      filemanager = osConfig.systemConstants.filemanager;

      spawn = argv: "spawn ${lib.concatStringsSep " " argv}";

      panelSpawn = argv: spawn (prefix ++ argv);
      locked = action: {
        inherit action;
        allow_when_locked = true;
      };
      noRepeat = action: {
        inherit action;
        repeat = false;
      };
      lockedNoRepeat = action: {
        inherit action;
        allow_when_locked = true;
        repeat = false;
      };

      commonBinds = {
        "Mod+Return" = noRepeat (spawn [ terminal ]);
        "Mod+Shift+Return" = noRepeat (spawn [ browser ]);
        "Mod+W" = noRepeat (spawn [ filemanager ]);

        "Mod+Shift+Backslash" = "cheatsheet-toggle";
        "Mod+Q" = noRepeat "window-close";
        "Mod+Escape" = noRepeat "window-close";
        "Mod+F" = noRepeat "window-toggle-fullscreen";
        "Mod+Shift+F" = noRepeat "window-toggle-maximize-to-edges";
        "Mod+Shift+V" = noRepeat "window-toggle-floating";
        "Mod+Shift+Print" = noRepeat "window-toggle-maximize";
        "Mod+Period" = "window-cycle-primary-extent";
        "Mod+Shift+E" = "session-quit";
        "Mod+O" = noRepeat "overview-toggle";

        # Scratchpad (Mod+Space belongs to the launcher above). The implicit
        # `default` scratchpad exists while no named ones are configured.
        "Mod+Shift+Space" = noRepeat "window-move-to-scratchpad";
        "Mod+Ctrl+Space" = noRepeat "window-restore-from-scratchpad";
        "Mod+Tab" = "scratchpad-toggle";
        "Mod+Shift+Tab" = "scratchpad-focus-next";

        # Layout mode (scrolling <-> dwindle).
        "Mod+Alt+T" = "workspace-set-layout toggle scrolling dwindle";

        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";

        "Mod+Shift+1" = "column-move-to-workspace 1";
        "Mod+Shift+2" = "column-move-to-workspace 2";
        "Mod+Shift+3" = "column-move-to-workspace 3";
        "Mod+Shift+4" = "column-move-to-workspace 4";
        "Mod+Shift+5" = "column-move-to-workspace 5";
        "Mod+Shift+6" = "column-move-to-workspace 6";

        "Mod+MouseMiddle" = noRepeat "window-toggle-maximize";
        "Mod+Shift+C" = "column-center";
        "Mod+Shift+Comma" = "window-modify-primary-extent -0.1";
        "Mod+Shift+Period" = "window-modify-primary-extent +0.1";
        "Mod+Shift+Semicolon" = "window-modify-height-up 0.1";
        "Mod+Shift+Slash" = "window-modify-height-down 0.1";
        "Mod+J" = "window-consume-or-expel-left";
        "Mod+Semicolon" = "window-consume-or-expel-right";

        "Mod+Shift+Left" = "window-focus-left";
        "Mod+Shift+Right" = "window-focus-right";
        "Mod+Shift+Down" = "window-focus-or-workspace-down";
        "Mod+Shift+Up" = "window-focus-or-workspace-up";

        "Mod+WheelLeft" = "workspace-previous";
        "Mod+WheelRight" = "workspace-next";
        "Mod+WheelDown" = "window-focus-right";
        "Mod+WheelUp" = "window-focus-left";
        "Mod+Shift+WheelDown" = "window-swap-right";
        "Mod+Shift+WheelUp" = "window-swap-left";
        "Mod+Ctrl+F" = "column-move-to-first";
        "Mod+Ctrl+L" = "column-move-to-last";
      };

      panelBinds =
        (lib.mapAttrs (_: argv: panelSpawn argv) toggles)
        // (lib.mapAttrs (_: argv: panelSpawn argv) screenshots)
        // {
          "Mod+Y" = panelSpawn wallpaper;
          "Mod+C" = spawn color;
          "Mod+Alt+L" = locked (panelSpawn lock);
        }
        // (lib.mapAttrs (_: argv: locked (panelSpawn argv)) hardware)
        // lib.genAttrs hardwareNoRepeat (name: lockedNoRepeat (panelSpawn hardware.${name}));
    in
    {
      programs.umbriel.settings.keybinds = commonBinds // panelBinds;
      programs.umbriel.settings.hot_corners.top_left = {
        enabled = true;
        delay_ms = 0;
        action = "overview-toggle";
      };
    };
}
