{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, ... }:
    let
      mkHost =
        hostDir:
        nixpkgs.lib.nixosSystem {
          modules = [
            ./configuration.nix
            hostDir
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                users.sqzume = ./home.nix;
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        nixos-vm = mkHost ./hosts/nixos-vm;
        desktop = mkHost ./hosts/desktop;
      };
    };
}
