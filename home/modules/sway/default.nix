{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.myModules.sway;
in
{
  options.myModules.sway = {
    enable = mkEnableOption "SwayWM desktop environment with waybar, dunst, rofi";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      # Sway and core (system-level programs.sway provides sway/swaylock/swayidle/swaybg)
      swaylock
      swayidle
      swaybg

      # Status bar
      waybar

      # App launcher
      rofi

      # Notifications
      dunst
      libnotify

      # Screenshots
      grim
      slurp
      wf-recorder

      # Clipboard
      wl-clipboard

      # Audio
      pavucontrol
      brightnessctl

      # Auto tiling
      autotiling-rs

      # Inhibit idle while audio playing
      sway-audio-idle-inhibit

      # Screen color temperature
      wlsunset

      # GTK config for Wayland
      nwg-look

      # Output management
      kanshi

      # File manager
      thunar
      gvfs
      thunar-volman
      thunar-archive-plugin
      file-roller

      # Network
      networkmanagerapplet

      # Clipboard manager
      copyq

      # Power menu icons
      icomoon-feather
      font-awesome

      # GTK utilities
      glib

      # GTK theming
      dconf
      gnome-themes-extra

      # Icon theme
      fluent-icon-theme
    ];

    gtk = {
      enable = true;
      theme = {
        name = "Adwaita-dark";
        package = pkgs.gnome-themes-extra;
      };
      gtk4.theme = {
        name = "Adwaita-dark";
        package = pkgs.gnome-themes-extra;
      };
      iconTheme = {
        name = "Fluent-dark";
        package = pkgs.fluent-icon-theme;
      };
      cursorTheme = {
        name = "Adwaita";
        package = pkgs.gnome-themes-extra;
      };
      gtk3.extraConfig = {
        gtk-application-prefer-dark-theme = 1;
      };
      gtk4.extraConfig = {
        gtk-application-prefer-dark-theme = 1;
      };
    };

    qt = {
      enable = true;
      platformTheme.name = "gtk3";
    };

    dconf.settings = {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
        gtk-theme = "Adwaita-dark";
      };
    };

    home.file.".config/sway/config".source = ./config;

    home.file.".config/waybar/config.jsonc" = {
      source = ./waybar/config.jsonc;
      onChange = ''${pkgs.procps}/bin/pkill -USR2 waybar || true'';
    };
    home.file.".config/waybar/style.css".source = ./waybar/style.css;

    home.file.".config/dunst/dunstrc".source = ./dunst/dunstrc;

    home.file.".config/rofi/fonts.rasi".source = ./rofi/fonts.rasi;
    home.file.".config/rofi/oxocarbon.rasi".source = ./rofi/oxocarbon.rasi;
    home.file.".config/rofi/launcher/config.rasi".source = ./rofi/launcher/config.rasi;
    home.file.".config/rofi/powermenu/powermenu.rasi".source = ./rofi/powermenu/powermenu.rasi;
    home.file.".config/rofi/powermenu/powermenu.sh" = {
      source = ./rofi/powermenu/powermenu.sh;
      executable = true;
    };
    home.file.".config/rofi/prompt/config.rasi".source = ./rofi/prompt/config.rasi;

    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
      ];
      config.common.default = "*";
    };
  };
}
