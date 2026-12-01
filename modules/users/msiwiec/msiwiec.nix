{
  inputs,
  lib,
  ...
}:
let
  name = "Marcin Siwiec";
  git-username = "marsiwiec";
  git-email = "marsiwiec@users.noreply.github.com";
in
{
  flake.modules.nixos.msiwiec = {
    home-manager.users.msiwiec = {
      imports = [ inputs.self.modules.homeManager.msiwiec ];
    };
    # Desktop stack shared by every host: the Noctalia shell plus the Umbriel
    # compositor.
    imports = with inputs.self.modules.nixos; [
      bottles
      containers
      flatpak
      niri
      noctalia
      R
      rclone
      thunar
      umbriel
    ];

    sops.secrets.github-token-nix-config = {
      owner = "msiwiec";
      group = "users";
      mode = "0400";
    };
    users.users.msiwiec = {
      isNormalUser = true;
      uid = lib.mkDefault 1000;
      description = name;
      extraGroups = [
        "wheel"
        "networkmanager"
        "kvm"
        "qemu"
        "i2c"
      ];
    };
  };
  flake.modules.homeManager.msiwiec =
    { lib, ... }:
    {
      imports = with inputs.self.modules.homeManager; [
        ai
        devenv
        devshells
        emacs
        firefox
        foot
        git
        # ghostty
        graphics-software
        helix
        lsp
        media
        office
        positron
        print3d
        python
        shell
        spicetify
        syncthing
        # zed
      ];

      home = {
        username = lib.mkDefault "msiwiec";
        homeDirectory = lib.mkDefault "/home/msiwiec";
        stateVersion = "26.05";
      };

      nix.extraOptions = ''
        !include /run/secrets/github-token-nix-config
      '';

      programs.git.settings.user = {
        name = git-username;
        email = git-email;
      };
    };
}
