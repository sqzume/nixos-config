{ ... }:
{
  imports = [ ./hardware-configuration.nix ];
  networking.hostName = "nixos";

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
  };

  home-manager.users.sqzume.imports = [ ./home.nix ];
}
