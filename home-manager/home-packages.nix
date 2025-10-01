{ pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;


  home.packages = with pkgs; [
    wget
    discord
    git
    vivaldi
    steam
    yazi
    btop
    starship
    docker
    krabby
    kitty
    microfetch

    obsidian
    dbeaver-bin
    dust
  ];

}
