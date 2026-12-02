{ pkgs, ... }: {
  imports = [
    ./opts.nix
    ./ui.nix

    ./treesitter.nix
    ./lsp.nix
  ];

  programs.nixvim = {
    enable = true;
    nixpkgs.useGlobalPackages = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    colorschemes.kanagawa = {
      enable = true;
    };

    extraPackages = with pkgs; [
      ripgrep
      fd
    ];
  };

}
