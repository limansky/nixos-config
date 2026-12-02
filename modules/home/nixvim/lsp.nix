{ pkgs, ... }: {
  programs.nixvim = {
    plugins = {
      rustaceanvim.enable = true;
      trouble.enable = true;
      lsp = {
        enable = true;
        servers = {
          metals.enable = true;
          ts_ls.enable = true;
        };
      };
    };
    extraPackages = with pkgs; [
      sbt
      coursier
      jdk17
    ];
  };
}
