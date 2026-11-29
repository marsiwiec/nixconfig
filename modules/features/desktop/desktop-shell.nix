{
  inputs,
  ...
}:
{
  # Desktop stack: the Noctalia shell plus its keybind set for niri. Hosts that
  # also run another compositor add that compositor's keybinds separately.
  flake.modules.nixos.desktop-shell = {
    imports = [ inputs.self.modules.nixos.noctalia ];
    home-manager.sharedModules = [
      inputs.self.modules.homeManager.niri-keybinds
    ];
  };
}
