{ host, ... }: let
  opts = import ../../hosts/${host}/options.nix;
in {
  services.displayManager = {
    # defaultSession = "none+xmonad";
    sddm = {
      enable = opts.xorgEnable || opts.waylandEnable;
      wayland.enable = !opts.xorgEnable;
    };
  };
}
