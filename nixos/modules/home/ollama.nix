{ pkgs, ... }:
{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;   # en nixpkgs viejos: acceleration = "cuda";
  };
}
