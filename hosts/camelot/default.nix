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
  networking.extraHosts = ''
    192.168.29.184 homepage.home.local
    192.168.29.184 jellyfin.home.local
    192.168.29.184 qbt.home.local
    192.168.29.184 sonarr.home.local
    192.168.29.184 radarr.home.local
    192.168.29.184 prowlarr.home.local
    192.168.29.184 bazarr.home.local
    192.168.29.184 request.home.local
    192.168.29.184 adguard.home.local
    192.168.29.184 files.home.local
    192.168.29.184 search.home.local
    192.168.29.184 git.home.local
    192.168.29.184 grafana.home.local
    192.168.29.184 power.home.local
    192.168.29.184 vikunja.home.local
  '';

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

    # KDE Plasma 6 + SwayWM (choose session at login)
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
    upower.enable = true;
    power-profiles-daemon.enable = true;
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
    gcc
    gnumake
    wget
    syncthing
    mpv
    nixd
    pavucontrol
    easyeffects
    libnotify
    fish
    fzf
    fd
    ddcutil
    ripgrep
    # KDE applications
    kdePackages.dolphin
    kdePackages.gwenview
    kdePackages.okular
    kdePackages.sddm-kcm
    wayland-utils
    wl-clipboard
  ];
  nixpkgs.config.allowUnfree = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  programs.fish.enable = true;
  programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
  programs.nix-ld.enable = true;

  # Nix
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };
  nix.trustedUsers = [ "blucin" ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    persistent = true;
    options = "--delete-older-than 1w";
  };

  system.stateVersion = "25.05";
}
