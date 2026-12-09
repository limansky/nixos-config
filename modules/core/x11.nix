{ host, ... }: let
  opts = import ../../hosts/${host}/options.nix;
in {
  services = {
    xserver = {
      enable = opts.xorgEnable;

      xkb = {
        layout = "us,ru";
        options = "grp:shifts_toggle,grp_led:scroll";
        variant = ",winkeys";
      };

      windowManager.xmonad = {
        enable = opts.xorgEnable;
        enableContribAndExtras = true;
      };
    };
  };
  environment.pathsToLink = ["/share/applications" "/share/xdg-desktop-portal"];
}
