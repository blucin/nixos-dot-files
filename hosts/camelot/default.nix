# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.devices = [ "nodev" ];
  boot.loader.grub.useOSProber = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_zen;

  # Networking
  networking.hostName = "camelot";
  networking.networkmanager.enable = true;
  networking.firewall = {
    enable = true;
    allowPing = true;
    # 27027 - Syncthing
    allowedTCPPorts = [
      1024  # Ephemeral ports for various applications
      25565 # Minecraft LAN
    ];
    allowedUDPPorts = [
      21027
    ];
  };

  # Timezone
  time.timeZone = "Asia/Kolkata";

  # Locale
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    useXkbConfig = true;
  };

  # Fonts configuration
  fonts.packages = with pkgs; [
    # Base fonts
    dejavu_fonts
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    # Modern sans-serif
    inter
    # Monospace
    nerd-fonts.jetbrains-mono
  ];

  # Services
  services = {
    open-webui = {
      enable = true;
      environment = {
        WEBUI_AUTH = "False";
        ANONYMIZED_TELEMETRY = "False";
      };
    };

    xserver.enable = true;

    # SwayWM on Wayland (uncomment below and comment out plasma6/sddm to use sway)
    # desktopManager.plasma6.enable = false;
    # displayManager.sddm.enable = true;
    # displayManager.sddm.wayland.enable = true;

    # KDE Plasma 6 on Wayland
    desktopManager.plasma6.enable = true;
    displayManager.sddm.enable = true;
    displayManager.sddm.wayland.enable = true;

    xserver.xkb.layout = "us";
    xserver.xkb.options = "eurosign:e,caps:escape";
    xserver.videoDrivers = [ "amdgpu" ];
    xserver.deviceSection = ''
      Option "TearFree" "true"
    '';
    pipewire = {
      enable = true;
      pulse.enable = true;
    };
    openssh.enable = true;
    tailscale.enable = true;
  };

  # Users
  users.users = {
    blucin = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
        "i2c"
      ];
      initialPassword = "changeme";
    };
  };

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

  # Packages
  environment.systemPackages = with pkgs; [
    android-tools
    vim
    git
    gvfs
    jmtpfs
    wget
    syncthing
    mpv
    nixd
    pavucontrol
    easyeffects
    libnotify
    fish
    ddcutil
    # KDE applications
    kdePackages.dolphin
    kdePackages.gwenview
    kdePackages.okular
    kdePackages.sddm-kcm
    wayland-utils
    wl-clipboard
    # SwayWM helpers
    brightnessctl
    swaylock
    swayidle
  ];
  nixpkgs.config.allowUnfree = true;

  # SwayWM (uncomment to replace KDE Plasma 6)
  # programs.sway = {
  #   enable = true;
  #   wrapperFeatures.gtk = true;
  # };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  programs.fish.enable = true;
  programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # Nix
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    persistent = true;
    options = "--delete-older-than 1w";
  };
  nix.settings.auto-optimise-store = true;

  system.stateVersion = "25.05";
}
