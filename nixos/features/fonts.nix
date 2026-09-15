{...}: {
  flake.nixosModules.fonts = {pkgs, ...}: {
    fonts.packages = with pkgs; [nerd-fonts.jetbrains-mono inter];

    fonts.fontconfig.defaultFonts.sansSerif = ["Inter"];
  };
}
