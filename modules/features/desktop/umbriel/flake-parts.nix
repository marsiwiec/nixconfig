{
  flake-file.inputs = {
    umbriel = {
      # The cachix branch points to the last commit CI actually cached.
      url = "github:noctalia-dev/umbriel/cachix";
      # Note: intentionally NOT following nixpkgs - Umbriel's binary cache is
      # built against its own locked nixpkgs (same rationale as niri-flake).
    };
    luciole.url = "github:noctalia-dev/luciole/cachix";
  };
}
