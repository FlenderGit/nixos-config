{ user, homeStateVersion, pkgs,... }: let user = "flender"; in{

  imports = [
    ./modules
    ./home-packages.nix
  ];

  home = {
    username = user;
    homeDirectory = "/home/${user}";
    stateVersion = "25.05";
  };

  programs.home-manager.enable = true;
  nixGL.vulkan.enable = true;
}
