{
  inputs,
  ...
}:
{
  flake.modules = {
    nixos.umbriel =
      { ... }:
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
      };

    homeManager.umbriel =
      { config, ... }:
      {
        imports = [
          inputs.umbriel.homeModules.default
          inputs.self.modules.homeManager.umbriel-stylix
          inputs.self.modules.homeManager.umbriel-window-rules
        ];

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
              # Equivalent of niri's hotkey-overlay.skip-at-startup.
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
              # Matches niri's focus-follows-mouse without warping/raising.
              focus = {
                follows_mouse = "sloppy";
                hover_raises = false;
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

            # Blur Noctalia's layer-shell surfaces. The bar and desktop widgets
            # sit on the wallpaper and keep the optimized (cached) path, while
            # panels/dock/notifications/OSD blur the live content behind them.
            # layer_rule = [
            #   {
            #     match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
            #     blur = true;
            #     blur_ignore_alpha = 0.5;
            #     blur_popups = true;
            #   }
            #   {
            #     match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
            #     blur_optimized = false;
            #   }
            # ];
          };
        };
      };
  };
}
