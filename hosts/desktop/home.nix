{ lib, ... }:
{
  wayland.windowManager.hyprland.settings = {
    monitor = [
      {
        output = "DP-1";
        mode = "1920x1080@144";
        position = "0x0";
        scale = "1";
      }
      {
        output = "HDMI-A-1";
        mode = "1920x1080@75";
        position = "-1920x0";
        scale = "1";
      }
    ];

    workspace_rule = lib.genList (i: {
      workspace = toString (i + 1);
      monitor = if i + 1 <= 6 then "DP-1" else "HDMI-A-1";
    }) 10;
  };
}
