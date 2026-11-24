{ pkgs, ... }:
{
  imports = [
    # Include the results of the hardware scan.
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

  # Networking
  networking.hostName = "camelot";
  networking.networkmanager.enable = true;
  networking.firewall = {
    enable = true;
    allowPing = true;
    allowedTCPPorts = [
      1024  # Ephemeral ports for various applications
      25565 # Minecraft LAN
      49374 # OpenCode mobile/browser pairing server
    ];
    allowedUDPPorts = [
      21027
    ];
    interfaces.enp34s0.allowedTCPPorts = [
      22 # SSH (for cross-machine git/rsync)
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

  # GPU / display hardware (specific to this host)
  services.xserver.videoDrivers = [ "amdgpu" ];
  services.xserver.deviceSection = ''
    Option "TearFree" "true"
  '';

  system.stateVersion = "25.05";
}