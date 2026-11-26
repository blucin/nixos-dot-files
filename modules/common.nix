{ pkgs, ... }:
let
  fonts = import ./fonts.nix;
in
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
    # Modern sans-serif (fallback; SF Pro is installed per-user)
    inter
    # Monospace
    nerd-fonts.jetbrains-mono
  ];

  fonts.fontconfig = {
    enable = true;
    antialias = true;

    hinting = {
      enable = true;
      style = "slight";
      autohint = false;
    };

    # Grayscale antialiasing, closest to macOS and safe under fractional scaling.
    subpixel.rgba = "none";

    defaultFonts = {
      sansSerif = [ fonts.ui "Inter" "Noto Sans" "DejaVu Sans" ];
      serif = [ "Noto Serif" "DejaVu Serif" ];
      monospace = [ fonts.mono "DejaVu Sans Mono" ];
      emoji = [ "Noto Color Emoji" ];
    };

    # SF Pro OTFs expose "SF Pro Text" / "SF Pro Display", not "SF Pro".
    localConf = ''
      <?xml version="1.0"?>
      <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
      <fontconfig>
        <match target="pattern">
          <test qual="any" name="family" compare="eq">
            <string>SF Pro</string>
          </test>
          <edit name="family" mode="assign" binding="same">
            <string>${fonts.ui}</string>
          </edit>
        </match>
      </fontconfig>
    '';
  };

  # Stock FreeType 2.14: CFF stem darkening is already on; keep it explicit.
  environment.sessionVariables.FREETYPE_PROPERTIES =
    "cff:no-stem-darkening=0 autofitter:no-stem-darkening=0";

  nixpkgs.config.allowUnfree = true;

  # Primary user (shared across all hosts)
  users.groups.battery_ctl = { };
  users.users.blucin = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "i2c"
      "battery_ctl"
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