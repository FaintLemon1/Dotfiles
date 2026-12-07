{ config, pkgs, ... }:


{
  # Nombre estable para la gráfica Intel (en lugar de card0/card1)
services.udev.extraRules = ''
  KERNEL=="card*", KERNELS=="0000:00:02.0", SUBSYSTEM=="drm", SUBSYSTEMS=="pci", SYMLINK+="dri/igpu"
'';

# Hyprland (Aquamarine) solo usará la Intel
environment.sessionVariables.AQ_DRM_DEVICES = "/dev/dri/igpu";



  hardware.graphics.enable = true;

  services.xserver.videoDrivers = [
    "nvidia"
  ];

  hardware.nvidia = {
    modesetting.enable = true;

    powerManagement = {
      enable = true;
      finegrained = true;
    };
    
    open = false;
    nvidiaSettings = true;

    package = config.boot.kernelPackages.nvidiaPackages.stable;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };

      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
  environment.systemPackages = with pkgs;[
    nvtopPackages.full # nvidia monitor 
  ];
}
