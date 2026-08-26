{inputs, ...}: {
  flake.nixosModules.nvf = {...}: {
    imports = [inputs.nvf.nixosModules.default];
    programs.nvf.enable = true;
    environment.variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
  };
}
