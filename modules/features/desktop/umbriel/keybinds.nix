{
  inputs,
  lib,
  ...
}:
let
  panel = inputs.self.lib.noctaliaPanel;
  inherit (panel)
    prefix
    color
    lock
    wallpaper
    toggles
    screenshots
    hardware
    ;
  # Bare Super is Umbriel-specific; Niri exposes it as Mod+Space only.
  umbrielToggles = toggles // {
    "Mod" = [
      "panel-toggle"
      "launcher"
    ];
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
        "Mod+Alt+F" = noRepeat "window-toggle-windowed-fullscreen";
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

        # Workspace selectors: a bare number is a workspace *name*, so dynamic
        # (positional) workspaces must be addressed with --index.
        "Mod+1" = "workspace-switch --index 1";
        "Mod+2" = "workspace-switch --index 2";
        "Mod+3" = "workspace-switch --index 3";
        "Mod+4" = "workspace-switch --index 4";
        "Mod+5" = "workspace-switch --index 5";
        "Mod+6" = "workspace-switch --index 6";

        "Mod+Shift+1" = "column-move-to-workspace --index 1";
        "Mod+Shift+2" = "column-move-to-workspace --index 2";
        "Mod+Shift+3" = "column-move-to-workspace --index 3";
        "Mod+Shift+4" = "column-move-to-workspace --index 4";
        "Mod+Shift+5" = "column-move-to-workspace --index 5";
        "Mod+Shift+6" = "column-move-to-workspace --index 6";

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
        "Mod+Ctrl+WheelUp" = "zoom-in";
        "Mod+Ctrl+WheelDown" = "zoom-out";
        "Mod+Ctrl+0" = "zoom-reset";
        "Mod+Shift+WheelDown" = "window-swap-right";
        "Mod+Shift+WheelUp" = "window-swap-left";
        "Mod+Ctrl+F" = "column-move-to-first";
        "Mod+Ctrl+L" = "column-move-to-last";
      };

      panelBinds =
        (lib.mapAttrs (_: argv: panelSpawn argv) umbrielToggles)
        // (lib.mapAttrs (_: argv: panelSpawn argv) screenshots)
        // {
          "Mod+Y" = panelSpawn wallpaper;
          "Mod+C" = panelSpawn color;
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
