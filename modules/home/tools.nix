{pkgs, ...}: {
  home.packages = with pkgs; [
    pavucontrol
    dunst
    gcr # gnome keyring prompter
  ];
}
