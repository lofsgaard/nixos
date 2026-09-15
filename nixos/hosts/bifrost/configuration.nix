{inputs, self, ...}: {
  flake.nixosConfigurations.bifrost = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [self.nixosModules.hostBifrost];
  };

  flake.nixosModules.hostBifrost = {config, pkgs, ...}: {
    imports = [
      self.nixosModules.base
      self.nixosModules.nixSettings
      self.nixosModules.unstable
      self.nixosModules.hyprland
      self.nixosModules.fonts
      self.nixosModules.nvidia
      self.nixosModules.pipewire
      self.nixosModules.firefox
      self.nixosModules.coolercontrol
      self.nixosModules.steam
      self.nixosModules.zsh
      self.nixosModules.nvf
      self.nixosModules.qtTheme
      ./hardware-configuration.nix
    ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    boot.kernelPackages = pkgs.linuxPackages;
    boot.extraModulePackages = with config.boot.kernelPackages; [nct6687d];
    boot.kernelModules = ["nct6687"];

    boot.initrd.luks.devices."luks-c4001583-6b5c-4d75-8bac-ab9c74b38a29".device =
      "/dev/disk/by-uuid/c4001583-6b5c-4d75-8bac-ab9c74b38a29";

    networking.hostName = "bifrost";
    networking.networkmanager.enable = true;

    time.timeZone = "Europe/Oslo";
    i18n.defaultLocale = "en_US.UTF-8";

    environment.systemPackages = [
      config.boot.kernelPackages.nct6687d
      self.packages.${pkgs.stdenv.hostPlatform.system}.git
    ];

    system.stateVersion = "26.05";
  };
}
