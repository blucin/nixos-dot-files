{ lib, ... }:
{
  options.dotfiles = {
    desktop.enable = lib.mkEnableOption "desktop environment (KDE Plasma 6 + Hyprland)";
  };
}