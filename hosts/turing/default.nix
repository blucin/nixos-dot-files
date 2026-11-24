{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  # Feature flags
  dotfiles.desktop.enable = true;

  # Bootloader
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.devices = [ "nodev" ];
  boot.loader.grub.useOSProber = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_zen;

  # Hibernation (resume from swap)
  boot.resumeDevice = "/dev/disk/by-label/NIXSWAP";

  # Networking
  networking.hostName = "turing";
  networking.networkmanager.enable = true;
  networking.firewall = {
    enable = true;
    allowPing = true;
    allowedTCPPorts = [
      22   # SSH
      1024 # Ephemeral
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

  # Laptop / power optimizations
  services.thermald.enable = true;        # Intel thermal management
  services.fstrim.enable = true;          # Periodic NVMe TRIM
  services.fwupd.enable = true;           # Firmware updates
  powerManagement.cpuFreqGovernor = "powersave";  # Prefer battery over raw perf

  # Intel GPU
  services.xserver.videoDrivers = [ "modesetting" ];

  system.stateVersion = "26.05";
}