{ pkgs, config, ... }:

{
  services.ollama = {
    enable = true;
    loadModels = [ "qwen2.5-coder:7b" ];
    acceleration = "cuda";
  };

  services.open-webui = {
    enable = true;
    port = 8888;
    host = "127.0.0.1";
  };
}
