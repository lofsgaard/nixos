{...}: {
  flake.nixosModules.cosmic = {...}: {
    services.desktopManager.cosmic.enable = true;
    services.displayManager.cosmic-greeter.enable = true;

    console.keyMap = "no";
    services.xserver.xkb.layout = "no";

    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };
}
