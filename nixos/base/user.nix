{...}: {
  flake.nixosModules.base = {pkgs, ...}: {
    nixpkgs.config.allowUnfree = true;

    users.users."fjs" = {
      isNormalUser = true;
      description = "fjs";
      extraGroups = ["networkmanager" "wheel"];
      shell = pkgs.zsh;
      packages = with pkgs; [];
    };

    environment.systemPackages = with pkgs; [
      vim
      vscode
      claude-code
      gh
      spotify
      discord
      unstable.devenv
      vlc
      zip
      unzip
      protonplus
      faugus-launcher
      bolt-launcher
      btop
      fastfetch
      obsidian
      grim
      slurp
      swappy
      kdePackages.dolphin
      kdePackages.kcalc
      imv
      wowup-cf
    ];
  };
}
