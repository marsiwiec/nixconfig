{
  # Stylix has no Umbriel target (unlike noctalia), so map the base16 palette
  # onto Umbriel's colour schema here. Role choices mirror Stylix's own
  # modules/noctalia/hm.nix so borders/overview and the shell agree.
  flake.modules.homeManager.umbriel-stylix =
    { config, lib, ... }:
    let
      c = config.lib.stylix.colors.withHashtag;
    in
    lib.mkIf config.stylix.enable {
      programs.umbriel.settings = {
        colors = {
          background = "${c.base00}FF";
          text_primary = "${c.base05}FF";
          text_muted = "${c.base04}FF";
          accent_primary = "${c.base0D}FF";
          accent_secondary = "${c.base0E}FF";
          warning = "${c.base0A}FF";
          error = "${c.base08}FF";
          insert_hint = "${c.base0C}80";
          backdrop = "${c.base00}FF";
          shadow = "${c.base00}7F";

          border = {
            focused = "${c.base0D}FF";
            unfocused = "${c.base03}FF";
            outer = "${c.base01}FF";
          };

          overview = {
            background_tint = "${c.base00}30";
            workspace_background = "${c.base00}44";
            badge = "${c.base0D}FF";
          };
        };

        input.cursor = {
          theme = config.stylix.cursor.name;
          size = config.stylix.cursor.size;
          follows_focus = true;
        };
      };
    };
}
