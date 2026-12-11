{ config, ... }:
let
  c = config.lib.stylix.colors;
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;

    settings = {
      mod = {
        _var = "SUPER";
      };
      terminal = {
        _var = "kitty";
      };
      menu = {
        _var = "rofi -show drun";
      };
      browser = {
        _var = "google-chrome-stable";
      };
      fileManager = {
        _var = "kitty";
      };

      config = {
        general = {
          gaps_in = 10;
          gaps_out = 10;
          border_size = 2;

          col = {
            active_border = {
              colors = [
                "rgb(${c.base0D})"
                "rgb(${c.base0C})"
              ];
              angle = 45;
            };
            inactive_border = "rgb(${c.base03})";
          };
        };
        decoration = {
          rounding = 10;
          blur = {
            size = 3;
            passes = 3;
          };
        };
        dwindle.preserve_split = true;
        misc.focus_on_activate = true;
        input = {
          repeat_delay = 220;
          repeat_rate = 30;
          accel_profile = "flat";
        };
      };

      window_rule = [
        {
          name = "suppress-maximize-events";
          match.class = ".*";
          suppress_event = "maximize";
        }
        {
          name = "fix-xwayland-drags";
          match = {
            class = "^$";
            title = "^$";
            xwayland = true;
            float = true;
            fullscreen = false;
            pin = false;
          };
          no_focus = true;
        }
        {
          name = "opacity";
          match.class = "kitty|dev.zed.Zed";
          opacity = "0.9 0.8";
        }
      ];
    };

    extraConfig = /* lua */ ''
      -- おーとすたーと
      hl.on("hyprland.start", function()
        hl.exec_cmd("quickshell")
        hl.exec_cmd("fcitx5 -d")
        hl.exec_cmd("ydotool key 125:1 2:1 125:0 2:0")
      end)

      -- あにめーしょん
      hl.curve( "snappy", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.0} } })

      hl.animation({ leaf = "windows",    enabled = true, speed = 3,  bezier = "snappy", style = "popin 80%" })
      hl.animation({ leaf = "windowsOut", enabled = true, speed = 2,  bezier = "snappy", style = "popin 80%" })
      hl.animation({ leaf = "workspaces", enabled = true, speed = 3,  bezier = "snappy", style = "slide" })
      hl.animation({ leaf = "fade",       enabled = true, speed = 3,  bezier = "snappy" })
      hl.animation({ leaf = "border",     enabled = true, speed = 5,  bezier = "snappy" })

      -- きーばいんど
      hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(terminal))
      hl.bind(mod .. " + C",      hl.dsp.window.close())
      hl.bind(mod .. " + M",      hl.dsp.exec_cmd("wlogout"))
      hl.bind(mod .. " + E",      hl.dsp.exec_cmd(fileManager))
      hl.bind(mod .. " + V",      hl.dsp.window.float({ action = "toggle" }))
      hl.bind(mod .. " + SPACE",  hl.dsp.exec_cmd(menu))
      hl.bind(mod .. " + P",      hl.dsp.window.pseudo())
      hl.bind(mod .. " + B",      hl.dsp.exec_cmd(browser))
      hl.bind(mod .. " + F",      hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
      hl.bind(mod .. " + D",      hl.dsp.exec_cmd("slurp | grim -g - - | wl-copy"))

      -- まうす
      hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })  -- Super + 左ドラッグ: 移動
      hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })  -- Super + 右ドラッグ: サイズ変更

      -- ふぉーかすいどう
      hl.bind(mod .. " + H",  hl.dsp.focus({ direction = "left" }))
      hl.bind(mod .. " + J",  hl.dsp.focus({ direction = "down" }))
      hl.bind(mod .. " + K",  hl.dsp.focus({ direction = "up" }))
      hl.bind(mod .. " + L",  hl.dsp.focus({ direction = "right" }))

      for i = 1, 10 do
        local key = i % 10
        hl.bind(mod .. " + " .. key,        hl.dsp.focus({ workspace = i }))
        hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
      end
    '';
  };
}
