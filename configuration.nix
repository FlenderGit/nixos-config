# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./modules
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    environment.systemPackages = with pkgs; [
      home-manager
      #fish
      #starship
    ];
    system.stateVersion = "25.05";
networking.hostName = "nixos";

#programs.fish.enable = false;
#programs.starship.enable = false;

/*
programs.command-not-found.enable = false;
programs.nix-index.enable = true;
programs.nix-index.enableFishIntegration = true;
*/
  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Paris";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "fr";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  /* users.users.flender = {
    isNormalUser = true;
    description = "tristan deloeil";
    extraGroups = [ "networkmanager" "wheel" ];
    # shell = pkgs.fish;
    packages = with pkgs; [
    #  thunderbird
    ];
  }; */

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;



  # List packages installed in system profile. To search, run:
  # $ nix search wget
  /* environment.systemPackages = with pkgs; [
    wget
    discord
    zed-editor
    git
    vivaldi
    steam
    yazi
    btop
    starship
    docker
    krabby
    kitty
  ]; */

#programs.kitty.enable = true;


  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
  ];

  /*
  programs.starship = {
    enable = true;
    presets = [
      "gruvbox-rainbow"
    ];
  }; */


    /*
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "toml" "make" "html" "catppuchin" "dockerfile" "svelte" "docker-compose" ];

    userSettings = {
        vim_mode = true;
        icon_theme = "Catppucin Macchiato";
        hour_format = "hour24";
        auto_update = false;
        theme = {
            mode = "system";
            light = "Catppucin Macchiato";
            dark = "Catppucin Macchiato";
        };
        terminal = {
          blinking = "off";
          docker = "botton";
        };
    };

  };*/



  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
   # Did you read the comment?

}
