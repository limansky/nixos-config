{ pkgs, ... }: {
  allowUnfreePackages = [ "intellij-idea" ];

  home.packages = with pkgs; [
    sbt
    coursier
    maven
    jetbrains.idea
  ];
}
