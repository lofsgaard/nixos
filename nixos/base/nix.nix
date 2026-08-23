{...}: {
  flake.nixosModules.nixSettings = {...}: {
    nix.settings.experimental-features = ["nix-command" "flakes"];
  };
}
