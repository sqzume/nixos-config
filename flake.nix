{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pulsar-mouse-linux = {
      url = "github:packerlschupfer/pulsar-mouse-linux";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      stylix,
      ...
    }@inputs:
    let
      pkgs-unstable = import nixpkgs-unstable {
        system = "x86_64-linux";
        config.allowUnfree = true;
      };

      mkHost =
        hostDir:
        nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit pkgs-unstable;
            inherit inputs;
          };
          modules = [
            ./configuration.nix
            hostDir
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = { inherit pkgs-unstable; };
                users.sqzume = ./home.nix;
              };
            }
            stylix.nixosModules.stylix
          ];
        };
    in
    {
      nixosConfigurations = {
        nixos = mkHost ./hosts/nixos;
      };
    };
}
