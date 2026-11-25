{
  description = "Blucin's NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }@inputs:
    let
      system = "x86_64-linux";

      # Build a host from hosts/<name>/ plus shared modules and Home Manager
      # (wired in as a NixOS module, so `nixos-rebuild switch` manages home too).
      mkHost = name: extraModules:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            { nixpkgs.overlays = [ inputs.helium.overlays.default ]; }
            ./modules/options.nix
            ./modules/common.nix
            ./modules/desktop.nix
            ./hosts/${name}
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.users.blucin = ./home/home.nix;
            }
          ] ++ extraModules;
        };
    in
    {
      nixosConfigurations = {
        camelot = mkHost "camelot" [ ];
        turing = mkHost "turing" [ ];
      };
    };
}