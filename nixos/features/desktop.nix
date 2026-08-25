{inputs, ...}: {
  flake.nixosModules.desktop = {pkgs, ...}: {
    imports = [
      inputs.noctalia.nixosModules.default
      inputs.noctalia-greeter.nixosModules.default
    ];

    programs.hyprland = {
      enable = true;
      package = pkgs.unstable.hyprland;
      portalPackage = pkgs.unstable.xdg-desktop-portal-hyprland;
      withUWSM = true;
      xwayland.enable = true;
    };

    programs.noctalia.enable = true;
    programs.noctalia.systemd.enable = true;
    programs.noctalia.recommendedServices.enable = true;

    programs.noctalia-greeter = {
      enable = true;
      settings = {
        appearance.scheme = "Synced";
        keyboard.layout = "no";
      };
    };

    services.gnome.gnome-keyring.enable = true;
    security.pam.services.greetd.enableGnomeKeyring = true;

    environment.systemPackages = with pkgs; [
      ghostty
      kdePackages.dolphin
      bibata-cursors
    ];

    environment.sessionVariables = {
      XCURSOR_THEME = "Bibata-Modern-Ice";
    };

    console.keyMap = "no";
    services.xserver.xkb.layout = "no";

    xdg.portal = {
      enable = true;
    };

    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };
}
