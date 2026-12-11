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

  fileSystems."/mnt/share" = {
    device = "//debian/share";
    fsType = "cifs";
    options = [
      "credentials=/etc/nixos/smb-secrets"
      "uid=1000" # sqzume
      "gid=100" # users
      "noauto"
      "nofail"
      "_netdev"
      "x-systemd.automount" # アクセスしたときにマウント
      "x-systemd.idle-timeout=60" # 60秒使わなければ解除
      "x-systemd.mount-timeout=10s"
    ];
  };
}
