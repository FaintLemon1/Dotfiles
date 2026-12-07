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

  # Turing (T1000) es anterior a Ampere: el modo fino (0x02) no aplica, se usa el grueso (0x01)
  boot.extraModprobeConfig = ''
    options nvidia NVreg_DynamicPowerManagement=0x01
  '';

  hardware.nvidia = {
    modesetting.enable = true;

    powerManagement = {
      enable = true;
      # finegrained quitado: fija 0x02, que en Turing deja el estado en "Not supported"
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

  environment.systemPackages = with pkgs; [
    nvtopPackages.full # nvidia monitor
  ];
}
