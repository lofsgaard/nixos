{inputs, ...}: {
  flake.nixosModules.desktop = {pkgs, ...}: {
    imports = [inputs.noctalia.nixosModules.default];

    programs.hyprland = {
      enable = true;
      package = pkgs.unstable.hyprland;
      portalPackage = pkgs.unstable.xdg-desktop-portal-hyprland;
    };

    programs.noctalia.enable = true;
    programs.noctalia.systemd.enable = true;
    programs.noctalia.recommendedServices.enable = true;

    services.greetd = {
      enable = true;
      settings.default_session.command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --cmd Hyprland";
    };

    services.gnome.gnome-keyring.enable = true;
    security.pam.services.greetd.enableGnomeKeyring = true;

    environment.systemPackages = with pkgs; [
      ghostty
      kdePackages.dolphin
    ];

    console.keyMap = "no";
  };
}
