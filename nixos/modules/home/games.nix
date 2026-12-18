#games configuration
{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    prismlauncher
    discord
  ];

}
