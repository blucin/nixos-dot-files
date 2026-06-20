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
      # Sway and core
      sway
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
    ];

    home.file.".config/sway/config".source = ./config;

    home.file.".config/waybar/config" = {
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

    # GTK dark theme
    dconf.settings = {
      "org/gnome/desktop/interface" = {
        gtk-theme = "Adwaita-dark";
        color-scheme = "prefer-dark";
      };
    };

    xdg.portal = {
      enable = true;
      wlr.enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
      ];
    };
  };
}
