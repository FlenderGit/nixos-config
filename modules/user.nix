{ pkgs, user, ... }: {

  users = {
    defaultUserShell = pkgs.fish;
    users.${user} = {
      isNormalUser = true;
      description = "tristan deloeil";
      extraGroups = [ "wheel" "networkmanager" ];
    };
  };

  #programs.kitty.enable = true;

  programs.starship = {
    enable = true;
    presets = [
      "gruvbox-rainbow"
    ];
  };

  programs.steam = {
    enable = true;
  };

  programs.fish = {
    enable = true;
    shellAliases = {
      ll = "ls -l";
      gs = "git status";
      cl = "clear";

      cb = "cargo build";
		cc = "cargo check";
		cdo = "cargo doc --open";
		cr = "cargo run";

		ncg = "sudo nix-collect-garbage -d";

		nixos = "cd /etc/nixos";
		store = "cd /nix/store";
		conf = "cd ~/.config";
    };
    shellInit = "
        starship init fish | source

        set my_pokemon_list ampharos 'ampharos -f mega' phanpy azumarill donphan absol trevenant jirachi hawlucha farfetchd kabutops aerodactyl mareep delibird smeargle nuzleaf breloom mawile zangoose honchkrow gliscor shaymin excadrill whimsicott archen zoroark reuniclus galvantula ferrothorn beheeyem chandelure meloetta genesect reshiram delphox diggersby pancham aegislash malamar sylveon goomy goodra hoopa
        set random_pokemon $my_pokemon_list[(random 1 (count $my_pokemon_list))]
        krabby name $random_pokemon
    ";
  };

  /*
  programs.git = {
    enable = true;
    config = {
      user.name = "FlenderGit";
      user.email = "tristan.deloeil@gmail.com";
      init.defaultBranch = "main";
    };
    }; */


  # services.getty.autologinUser = user;
}
