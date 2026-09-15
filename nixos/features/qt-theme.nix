{inputs, ...}: {
  flake.nixosModules.qtTheme = {
    pkgs,
    lib,
    ...
  }: let
    system = pkgs.stdenv.hostPlatform.system;
    hyprqt6engine = inputs.hyprqt6engine.packages.${system}.default;
    catppuccinKde = pkgs.catppuccin-kde.override {
      flavour = ["mocha"];
      accents = ["mauve"];
    };
    catppuccinKvantum = pkgs.catppuccin-kvantum.override {
      variant = "mocha";
      accent = "mauve";
    };
  in {
    environment.systemPackages = [
      hyprqt6engine
      pkgs.kdePackages.qtstyleplugin-kvantum
      catppuccinKde
      catppuccinKvantum
    ];

    environment.sessionVariables.QT_QPA_PLATFORMTHEME = "hyprqt6engine";
    environment.sessionVariables.QT_STYLE_OVERRIDE = "kvantum-dark";

    environment.sessionVariables.QT_PLUGIN_PATH = lib.concatStringsSep ":" [
      "${hyprqt6engine}/lib/qt-6"
      "${pkgs.kdePackages.qtstyleplugin-kvantum}/lib/qt-6/plugins"
    ];

    environment.etc."xdg/hypr/hyprqt6engine.conf".text = ''
      theme {
          color_scheme = ${catppuccinKde}/share/color-schemes/CatppuccinMochaMauve.colors
          style = kvantum-dark
          font = Inter
          font_size = 10
      }
    '';

    environment.etc."xdg/Kvantum/kvantum.kvconfig".text = ''
      [General]
      theme=catppuccin-mocha-mauve
    '';
  };
}
