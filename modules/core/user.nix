{
  pkgs,
  inputs,
  host,
  username,
  ...
}:
{
  programs.fish.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
    ]; # Enable ‘sudo’ for the user.
    shell = pkgs.fish;
  };

  nix.settings.allowed-users = [ "${username}" ];

  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;
    extraSpecialArgs = {
      inherit (inputs) dotfiles nixvim;
      inherit host;
    };
    users.${username} = {
      imports = [
        # inputs.noctalia.homeModules.default
        inputs.nixvim.homeModules.nixvim
        ./../home
      ];
      home = {
        username = "${username}";
        homeDirectory = "/home/${username}";
        stateVersion = "26.05";
      };
    };
  };
}
