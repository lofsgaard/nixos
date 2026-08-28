{inputs, ...}: {
  flake.nixosModules.nvf = {...}: {
    imports = [inputs.nvf.nixosModules.default];
    programs.nvf.enable = true;
    programs.nvf.settings.vim = {
      lsp.enable = true;
      lsp.formatOnSave = true;
      treesitter.vendorCLI = true;
      theme = {
        enable = true;
        name = "catppuccin";
        style = "mocha";
      };
      autocomplete.blink-cmp = {
        enable = true;
        setupOpts.keymap.preset = "default";
      };
      utility.oil-nvim.enable = true;
      languages = {
        enableTreesitter = true;
        enableFormat = true;
        nix.enable = true;
        go.enable = true;
        python.enable = true;
      };
    };
    environment.variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
  };
}
