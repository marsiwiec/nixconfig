{
  inputs,
  lib,
  ...
}:
{
  flake.modules = {
    nixos.umbriel =
      { pkgs, ... }:
      {
        home-manager.sharedModules = [
          inputs.self.modules.homeManager.umbriel
        ];

        imports = [
          inputs.umbriel.nixosModules.default
        ];

        # Installs the compositor, registers the display-manager session and
        # wires xdg-desktop-portal-umbriel. The noctalia.cachix.org substituter
        # is already declared in noctalia.nix and hosts Umbriel's binaries too.
        programs.umbriel.enable = true;
        services.gvfs.enable = true;

        xdg.portal = {
          enable = true;
          extraPortals = lib.mkForce [
            inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
            pkgs.xdg-desktop-portal-gtk
          ];
          config.common = {
            default = lib.mkForce [ "gtk" ];
            "org.freedesktop.impl.portal.FileChooser" = [
              "luciole"
              "gtk"
            ];
          };
        };
      };

    homeManager.umbriel =
      { config, ... }:
      {
        imports = [
          inputs.umbriel.homeModules.default
          inputs.luciole.homeModules.default
          inputs.self.modules.homeManager.umbriel-keybinds
          inputs.self.modules.homeManager.umbriel-stylix
          inputs.self.modules.homeManager.umbriel-window-rules
        ];

        programs.luciole.enable = true;
        programs.umbriel = {
          enable = true;

          settings = {
            # Noctalia renders its Umbriel theme here once its "Umbriel"
            # template is enabled. Optional so a missing file is ignored; the
            # declarative config below wins for any colour it also defines.
            include.optional.files = [
              "${config.xdg.configHome}/umbriel/noctalia.toml"
            ];

            general = {
              mod_key = "Super";
              show_cheatsheet = false;
            };

            environment = {
              QT_QPA_PLATFORM = "wayland";
              ELECTRON_OZONE_PLATFORM_HINT = "auto";
            };

            appearance = {
              prefer_no_csd = true;
              border_width = 3;
              corner_radius = 8;

              shadow = {
                enabled = true;
                softness = 10;
                offset_x = 2;
                offset_y = 2;
              };

              blur = {
                enabled = true;
                optimized = true;
                passes = 2;
                radius = 3;
                noise = 0.02;
                brightness = 0.9;
                contrast = 0.9;
                saturation = 1.1;
              };
            };
            animation = {
              duration_ms = 125;
            };

            input = {
              keyboard = {
                layout = "pl";
                options = "caps:escape";
                numlock_toggle = true;
              };
              focus = {
                follows_mouse = "sloppy";
                hover_raises = false;
              };
              cursor = {
                hide_when_typing = true;
                # Keyboard focus moves the pointer, matching niri's
                # warp-mouse-to-focus (and Noctalia's window switcher).
                follows_focus = true;
              };
              touchpad = {
                natural_scroll = true;
              };
            };

            layout = {
              gap = 4;
              extent_presets = [
                0.333
                0.5
                0.667
              ];
              struts = {
                left = 3;
                right = 3;
              };
            };
          };
        };
      };
  };
}
