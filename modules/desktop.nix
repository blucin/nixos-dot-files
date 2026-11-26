{ config, lib, pkgs, ... }:
{
  config = lib.mkIf config.dotfiles.desktop.enable {
    services = {
      xserver = {
        enable = true;
        xkb.layout = "us";
        xkb.options = "eurosign:e,caps:escape";
      };

      # KDE Plasma 6 + Hyprland (choose session at login)
      desktopManager.plasma6.enable = true;
      displayManager.sddm.enable = true;
      displayManager.sddm.wayland.enable = true;

      pipewire = {
        enable = true;
        pulse.enable = true;
      };
      upower.enable = true;
      power-profiles-daemon.enable = true;
    };

    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
    };

    # Needed by Home Manager's GTK/dconf settings.
    programs.dconf.enable = true;

    # KDE exclusions (remove bloat from default Plasma install)
    environment.plasma6.excludePackages = with pkgs; [
      kdePackages.elisa
      kdePackages.kdepim-runtime
      kdePackages.kmahjongg
      kdePackages.kmines
      kdePackages.konversation
      kdePackages.kpat
      kdePackages.ksudoku
      kdePackages.ktorrent
    ];

    # Graphical / desktop applications
    environment.systemPackages = with pkgs; [
      gvfs
      mpv
      pavucontrol
      easyeffects
      libnotify
      ddcutil
      # KDE applications
      kdePackages.dolphin
      kdePackages.gwenview
      kdePackages.okular
      kdePackages.sddm-kcm
      wayland-utils
      wl-clipboard
    ];
  };
}