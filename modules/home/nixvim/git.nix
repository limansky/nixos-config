{ ... }: {
  programs.nixvim = {
    plugins = {
      gitsigns = {
        enable = true;
      };
    };
    keymaps = [
      {
        mode = "n";
        key = "<leader>hs";
        action.__raw = "require('gitsigns').stage_hunk";
        options.desc = "Stage hunk";
      }
    ];
  };
}
