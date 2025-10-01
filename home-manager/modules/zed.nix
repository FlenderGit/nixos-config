{ pkgsUnstable, ... }: {
  programs.zed-editor = {
    enable = true;
    package = pkgsUnstable.zed-editor;

    extensions = [ "nix" "toml" "make" "html" "catppuchin" "catppuchin-icons" "dockerfile" "svelte" "docker-compose" ];

    userSettings = {
        vim_mode = true;
        icon_theme = "Catppuccin Macchiato";
        hour_format = "hour24";
        auto_update = false;
        theme = {
            mode = "system";
            light = "One Light";
            dark = "Catppuccin Macchiato";
        };
        terminal = {
          blinking = "off";
          docker = "botton";
        };

        agent = {
          default_model = {
                provider = "ollama";
                model = "qwen2.5-coder:7b";
          };
          version = "2";
        };


        lsp = {
          rust-analyzer = {
            binary = {
              path = "/run/current-system/sw/bin/rust-analyzer";
            };
          };
        };
        show_completions_on_input = true;
    };

  };
}
