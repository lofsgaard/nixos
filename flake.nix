{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    wrappers.url = "github:Lassulus/wrappers";
    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprqt6engine = {
      url = "github:hyprwm/hyprqt6engine";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs = inputs @ {flake-parts, ...}:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux"];
      imports = let
        fs = inputs.nixpkgs.lib.fileset;
        # hardware-configuration.nix files use `modulesPath`, which only exists inside a
        # NixOS module tree, not at the flake-parts top level, so they must not be
        # auto-imported here — they're pulled in via each host's own `imports` instead.
        nixFiles =
          fs.fileFilter
          (f: f.hasExt "nix" && builtins.substring 0 1 f.name != "_" && f.name != "hardware-configuration.nix")
          ./.;
        allButFlake = fs.difference nixFiles ./flake.nix;
      in
        fs.toList allButFlake;
    };
}
