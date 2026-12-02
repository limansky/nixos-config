{
  host,
  pkgs,
  ...
}:
{
  nixpkgs.overlays = [
    (final: prev: {
      networkmanager-openconnect = prev.networkmanager-openconnect.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          (prev.fetchpatch {
            url = "https://raw.githubusercontent.com/gentoo/gentoo/refs/heads/master/net-vpn/networkmanager-openconnect/files/networkmanager-openconnect-1.2.10-private-connections.patch";
            hash = "sha256-DUOLog92rOLQsI0N4K/Ji1LHqXvuCnpJ5SDDf1WB9uM=";
          })
        ];
        NIX_CFLAGS_COMPILE = toString (old.NIX_CFLAGS_COMPILE or "") + " -std=gnu99";
      });
    })
  ];

  networking = {
    hostName = "${host}";
    networkmanager = {
      enable = true;
      plugins = [ pkgs.networkmanager-openconnect ];
    };
    firewall = {
      enable = true;
      allowedTCPPorts = [
        22
      ];
    };
  };
}
