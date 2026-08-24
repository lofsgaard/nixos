{...}: {
  flake.nixosModules.zsh = {...}: {
    programs.zsh = {
      enable = true;
      autosuggestions.enable = true;
      enableCompletion = true;
      syntaxHighlighting.enable = true;
      ohMyZsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = ["git"];
      };
      shellAliases = {
        nrs = "sudo nixos-rebuild switch --flake /home/fjs/nixos#bifrost";
        nru = "nix flake update --flake /home/fjs/nixos";
      };
      interactiveShellInit = ''
        eval "$(devenv hook zsh)"
      '';
    };
  };
}
