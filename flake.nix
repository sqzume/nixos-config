{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      stylix,
      ...
    }:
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
            stylix.nixosModules.stylix
          ];
        };
    in
    {
      nixosConfigurations = {
        nixos-vm = mkHost ./hosts/nixos-vm;
        nixos = mkHost ./hosts/nixos;
      };
    };
}
