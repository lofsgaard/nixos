{...}: {
  flake.nixosModules.desktop = {...}: {
    services.xserver.enable = true;
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    services.xserver.xkb = {
      layout = "no";
      variant = "";
    };
    console.keyMap = "no";
  };
}
