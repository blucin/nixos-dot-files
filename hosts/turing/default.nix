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
  boot.kernelModules = [ "thinkpad_acpi" ];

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
  # thermald exits on ThinkPads with firmware/EC thermal management, so it is
  # intentionally not enabled. Fan curves are handled by the firmware.
  services.fstrim.enable = true;          # Periodic NVMe TRIM
  services.fwupd.enable = true;           # Firmware updates
  # PPD owns the power profile; do not pin a separate CPU governor.

  # Let the Noctalia battery plugin write the charge threshold without root.
  services.udev.extraRules = ''
    ACTION=="add|change", SUBSYSTEM=="power_supply", KERNEL=="BAT0", RUN+="${pkgs.coreutils}/bin/chgrp battery_ctl /sys%p/charge_control_end_threshold /sys%p/charge_control_start_threshold"
    ACTION=="add|change", SUBSYSTEM=="power_supply", KERNEL=="BAT0", RUN+="${pkgs.coreutils}/bin/chmod 0664 /sys%p/charge_control_end_threshold /sys%p/charge_control_start_threshold"
  '';

  # Lid behavior is explicit; it matches the previous effective behavior.
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    HandleLidSwitchDocked = "ignore";
    IdleAction = "ignore";
  };

  # Optional deeper sleep: test `systemctl hibernate` first, then uncomment.
  # services.logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
  # systemd.sleep.settings.Sleep.HibernateDelaySec = "2h";

  # Intel GPU
  services.xserver.videoDrivers = [ "modesetting" ];

  system.stateVersion = "26.05";
}