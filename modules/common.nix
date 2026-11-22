{ pkgs, ... }:
{
  # Timezone / locale / console
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    useXkbConfig = true;
  };

  # Fonts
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

  nixpkgs.config.allowUnfree = true;

  # Primary user (shared across all hosts)
  users.users.blucin = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "i2c"
    ];
    initialPassword = "changeme";
  };

  # Always-on networking daemons
  services.openssh.enable = true;
  services.tailscale.enable = true;

  # Programs wired into the system config
  programs.fish.enable = true;
  programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
  programs.nix-ld.enable = true;

  # Base CLI / dev tools (graphical apps live in modules/desktop.nix)
  environment.systemPackages = with pkgs; [
    android-tools
    vim
    git
    gcc
    gnumake
    wget
    syncthing
    nixd
    fish
    fzf
    fd
    ripgrep
  ];

  # Nix configuration
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    trusted-users = [ "blucin" ];
  };
  nix.gc = {
    automatic = true;
    dates = "weekly";
    persistent = true;
    options = "--delete-older-than 1w";
  };
}