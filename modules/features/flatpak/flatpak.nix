{ inputs, ... }:
{
  flake.modules.nixos.flatpak = {
    imports = [
      inputs.nix-flatpak.nixosModules.nix-flatpak
    ];

    home-manager.sharedModules = [
      inputs.nix-flatpak.homeManagerModules.nix-flatpak
      inputs.self.modules.homeManager.flatpak
    ];

    services.flatpak = {
      enable = true;
      packages = [
        "io.github.kolunmi.Bazaar"
        "com.github.tchx84.Flatseal"
      ];
    };
  };

  flake.modules.homeManager.flatpak = {
    # Zotero is installed as a user Flatpak outside this config. Its sandbox
    # has no secret-service access by default, so let it talk to the keyring.
    xdg.dataFile."flatpak/overrides/org.zotero.Zotero".text = ''
      [Session Bus Policy]
      org.freedesktop.secrets=talk
    '';
  };
}
