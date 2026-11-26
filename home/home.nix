{ config, pkgs, inputs, ... }:
let
  username = "blucin";
  homeDirectory = "/home/blucin";
  repo = "${config.home.homeDirectory}/Turing";
in
{
  imports = [
    ./modules/fish
    ./modules/alacritty
    ./modules/starship
    ./modules/direnv.nix
    ./modules/git.nix
    ./modules/zen-browser.nix
    ./modules/theme.nix
    ./modules/java.nix
    ./modules/noctalia.nix
  ];

  home.username = username;
  home.homeDirectory = homeDirectory;

  home.sessionVariables = {
    FREETYPE_PROPERTIES = "cff:no-stem-darkening=0 autofitter:no-stem-darkening=0";
    ZED_FONTS_GAMMA = "1.8";
    ZED_FONTS_GRAYSCALE_ENHANCED_CONTRAST = "1.2";
  };

  # Live config: edit these files directly, no rebuild needed.
  xdg.configFile = {
    "hypr".source =
      config.lib.file.mkOutOfStoreSymlink "${repo}/home/modules/hypr";

    "zed/settings.json".source =
      config.lib.file.mkOutOfStoreSymlink "${repo}/home/modules/zed/settings.json";

    "zed/keymap.json".source =
      config.lib.file.mkOutOfStoreSymlink "${repo}/home/modules/zed/keymap.json";
  };

  home.packages =
    with pkgs;
    [
      alacritty
      bat
      btop
      easyeffects
      obsidian
      obs-studio
      opencode
      vscode-fhs
      git
      helium
      htop
      lazygit
      hyprpolkitagent
      wl-clipboard
      just
      vesktop
      neovim
      ncdu
      nitch
      nil
      zed-editor
      starship
    ];

  services = {
    syncthing = {
      enable = true;
    };
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 1w";
  };

  home.stateVersion = "25.05";
}