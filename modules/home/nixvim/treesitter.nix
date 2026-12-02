{ ... }: {
  programs.nixvim = {
    plugins = {
      treesitter = {
        enable = true;
        settings = {
          highlight.enable = true;
          indent.enable = true;
          ensure_installed = [
            "lue"
            "typescript"
            "javascript"
            "tsx"
            "yaml"
            "html"
            "css"
            "gitignore"
            "dockerfile"
            "nix"
          ];
        };
      };

      treesitter-context = {
        enable = true;
        settings = {
          enable = true;
          mode = "cursor";
        };
      };
    };
  };
}
