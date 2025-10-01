{ config, lib, ... }:

{
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia-container-toolkit.enable = true;

    hardware.nvidia = {
       modesetting.enable = true;
       powerManagement.finegrained = false;
       open = true;
       nvidiaSettings = true;

       package = config.boot.kernelPackages.nvidiaPackages.production;

       prime = {
         		offload = {
         			enable = true;
         			enableOffloadCmd = true;
         		};

         		nvidiaBusId = "PCI:1:0:0";
         		intelBusId = "PCI:0:2:0";
         	};
    };
}
