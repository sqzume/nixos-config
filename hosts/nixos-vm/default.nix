{ ... }:
{
  imports = [ ./hardware-configuration.nix ];
  home-manager.users.sqzume.imports = [ ./home.nix ];
  networking.hostName = "nixos-vm";
}
