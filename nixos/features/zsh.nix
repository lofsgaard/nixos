{...}: {
  flake.nixosModules.zsh = {...}: {
    programs.zsh = {
      enable = true;
      ohMyZsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = ["git"];
      };
    };
  };
}
