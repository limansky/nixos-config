{ pkgs, ... }: {
  home.packages = with pkgs; [
    pavucontrol
    dunst
    gcr_4 # gnome keyring prompter
  ];
}
