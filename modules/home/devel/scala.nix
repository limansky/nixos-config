{pkgs, ...}: {
  allowUnfreePackages = ["idea"];

  home.packages = with pkgs; [
    sbt
    coursier
    maven
    intellij-idea
  ];
}
