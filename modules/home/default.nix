{ lib, host, ... }: let
  opts = import ../../hosts/${host}/options.nix;
in {
  imports = [
    ./cli.nix
    ./term.nix
    ./git.nix
    ./tools.nix
    ./wayland.nix
    ./messaging.nix
    ./unfree.nix
    ./graphics.nix
    ./ai.nix
    ./office.nix
    ./adguard.nix

    ./devel

    ./nixvim
  ] ++ lib.optional opts.xorgEnable ./xmonad.nix
    ++ lib.optional opts.waylandEnable ./wayland.nix
  ;
}
