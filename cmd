sudo nixos-rebuild switch --flake .#laptop --upgrade

home-manager switch --flake .#flender --extra-experimental-features nix-command --extra-experimental-features flakes
