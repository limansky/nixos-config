{ ... }: {
  services.displayManager = {
    # defaultSession = "none+xmonad";
    sddm = {
      enable = true;
      #      wayland.enable = true;
    };
  };
}
