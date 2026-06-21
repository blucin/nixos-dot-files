{
  description = "Blucin's NixOS Configuration";

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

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
    noctalia = {
      url = "github:noctalia-dev/noctalia/legacy-v4";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      nixosConfigurations = {
        sandcastle = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/sandcastle/default.nix
          ];
        };
        camelot = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/camelot/default.nix
          ];
        };
      };

      homeConfigurations."blucin@camelot" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit inputs; };
        modules = [
          ({ ... }: {
            imports = [ inputs.noctalia.homeModules.default ];
          })
          ./home/home.nix
        ];
      };
    };
}
