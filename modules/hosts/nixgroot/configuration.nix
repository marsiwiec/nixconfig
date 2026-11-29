{
  inputs,
  lib,
  ...
}:
{
  flake.modules = {
    nixos.nixgroot =
      {
        config,
        pkgs,
        ...
      }:
      {
        home-manager.sharedModules = [
          inputs.self.modules.homeManager.niri-outputs-nixgroot
          inputs.self.modules.homeManager.umbriel-outputs-nixgroot
          inputs.self.modules.homeManager.nixgroot-protonvpn-settings
          inputs.self.modules.homeManager.umbriel-keybinds
        ];
        imports =
          with inputs.self.modules.nixos;
          [
            host-common
            default-settings
            desktop-shell
            gaming
            msiwiec
            umbriel
            nixgroot-filesystem
            nixgroot-cooling
            nvidia
            nvidia-passthrough
            # protonvpn
            # protonvpn-tailscale
          ]
          ++ [
            (inputs.self.factory.llamaCpp "cuda")
          ];

        ### Fix for Lexar nvme SSDs ###
        boot = {
          kernelParams = [ "nvme_core.default_ps_max_latency_us=0" ];
        };

        networking.hostName = "nixgroot";
        stylix = {
          image = "${config.systemConstants.wallpaperDir}/flowers.png";
          base16Scheme = "${pkgs.base16-schemes}/share/themes/everforest-dark-soft.yaml";
        };
      };
  };
}
