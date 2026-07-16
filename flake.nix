{
  description = "NixOS configuration for T14 Gen1 AMD and Proxmox VM";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia/v5.0.0";
    };
  };

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  outputs =
    { nixpkgs, home-manager, noctalia, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      nixosConfigurations.t14-g1 = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit noctalia; };
        modules = [
          ./hosts/t14-g1/hardware.nix
          ./hosts/t14-g1/system.nix

          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit noctalia; };
              users.lurch = import ./home/t14-g1;
            };
          }
        ];
      };

      nixosConfigurations.proxmox-vm = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./hosts/proxmox-vm/hardware.nix
          ./hosts/proxmox-vm/system.nix

          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.lurch = import ./home/proxmox-vm;
            };
          }
        ];
      };
    };
}
