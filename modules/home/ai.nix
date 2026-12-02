{ pkgs, ... }: {
  allowUnfreePackages = [ "claude-code" ];
  home.packages = with pkgs; [
    claude-code
    codex
    pi-coding-agent
  ];
}
