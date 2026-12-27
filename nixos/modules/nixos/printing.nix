{ pkgs, ... }:

{
  # CUPS - servicio de impresión
  services.printing.enable = true;

  # Descubrimiento en red (impresora y escáner)
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true; # abre UDP 5353
  };

  # SANE - servicio de escaneo
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
    disabledDefaultBackends = [ "escl" ]; # evita que el escáner salga duplicado
  };
  services.udev.packages = [ pkgs.sane-airscan ];

  # Se suma a los grupos definidos en cada host
  users.users.cesar.extraGroups = [ "scanner" "lp" ];

  environment.systemPackages = [ pkgs.simple-scan ];

  # Plan B: driver de Brother, solo si airscan no encuentra el escáner.
  # Descomenta los dos bloques y pon la IP real de la impresora.
  #
  # hardware.sane.brscan4 = {
  #   enable = true;
  #   netDevices.brother = {
  #     model = "DCP-T520W";
  #     ip = "192.168.1.X";
  #   };
  # };
  #
  # A brscan4 le falta saneBackendNames en el nixpkgs de tu flake.lock y sin
  # esto el rebuild falla. Quita el overlay cuando lo corrijan en nixpkgs.
  # nixpkgs.overlays = [
  #   (final: prev: {
  #     brscan4 = prev.brscan4.overrideAttrs (old: {
  #       passthru = (old.passthru or { }) // { saneBackendNames = [ "brother4" ]; };
  #     });
  #   })
  # ];
}
