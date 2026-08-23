# Working with this repo

Flake-parts based NixOS config. No home-manager — everything is plain NixOS
modules.

## Structure

- `flake.nix` auto-imports every `*.nix` file under the repo (except ones
  starting with `_` and `hardware-configuration.nix`) via
  `lib.fileset.fileFilter`. You don't need to list new files anywhere for
  them to be picked up by the flake.
- `nixos/base/*.nix` and `nixos/features/*.nix` — one file per concern, each
  defines exactly one `flake.nixosModules.<name> = {...}: {...}`. Keep them
  small and single-purpose (see `firefox.nix`, `steam.nix`,
  `coolercontrol.nix` for the pattern). The module name doesn't always match
  the filename (e.g. `user.nix` defines `nixosModules.base`) — check the
  file, don't assume.
- `nixos/hosts/<host>/configuration.nix` defines
  `flake.nixosConfigurations.<host>` (via `inputs.nixpkgs.lib.nixosSystem`)
  and a `flake.nixosModules.host<Host>` that lists which feature modules to
  import plus `./hardware-configuration.nix`. Currently one host: `bifrost`.
- `hardware-configuration.nix` is machine-generated, never hand-edit it, and
  never auto-import it at the flake-parts top level (it uses `modulesPath`,
  which only exists inside a NixOS module tree).

## nixpkgs channels

- `nixpkgs` input tracks **stable** (`nixos-26.05`). This is the default for
  everything.
- `nixpkgs-unstable` input tracks `nixos-unstable`, exposed as
  `pkgs.unstable.*` via an overlay in `nixos/base/unstable.nix`. Reach for
  `pkgs.unstable.<pkg>` only for things that specifically need bleeding
  edge (e.g. Hyprland). Everything else should come from the default
  `pkgs`.
- Flake inputs that themselves need fresh packages (e.g. `noctalia`) can
  `inputs.nixpkgs.follows = "nixpkgs-unstable"` directly instead of going
  through the overlay.

## Gotcha: untracked files are invisible to the flake

`nix flake check` / `nix build` on a local flake only see **git-tracked**
files. A new `.nix` file must be `git add`ed (staged is enough, doesn't need
to be committed) before the flake will find it — otherwise you get
`error: attribute 'foo' missing` even though the file is right there on
disk. Always `git add` new files before evaluating.

## Workflow

1. Make the change following the existing module pattern.
2. `git add` any new files (see gotcha above).
3. Verify before calling it done:
   - `nix flake check --no-build`
   - `nix build .#nixosConfigurations.bifrost.config.system.build.toplevel --no-link --dry-run`
4. Applying (`sudo nixos-rebuild switch`) is the user's call — don't run it
   unless asked, since it changes the running system.
5. Only commit when explicitly asked. Remote is `origin` →
   `git@github.com:lofsgaard/nixos.git`, branch `main`.

## Style

- Two-space indent, outer module args as `{...}` or only what's needed
  (`{inputs, ...}`, `{pkgs, ...}`, etc.), trailing semicolons.
- `with pkgs; [ ... ]` for package lists.
- No comments unless explaining a genuinely non-obvious constraint (see the
  `hardware-configuration.nix` note in `flake.nix` for the bar to clear).
