{ pkgs, ... }:
{
  imports = [
    ./nvim.nix
    ./hyprland.nix
  ];

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    firefox
    wlogout # Super+M のログアウトメニュー
    grim # スクリーンショット
    slurp # 範囲選択
    wl-clipboard # wl-copy / wl-paste
    pavucontrol
    osu-lazer-bin
    claude-code
    obsidian
  ];

  programs.kitty.enable = true;
  programs.gh.enable = true;
  programs.git = {
    enable = true;
    settings.user = {
      name = "sqzume";
      email = "173809390+sqzume@users.noreply.github.com";
    };
  };
  programs.rofi = {
    enable = true;
    terminal = "kitty";
    extraConfig = {
      show-icons = true;
      modi = "drun,run";
    };
  };
  programs.google-chrome.enable = true;
  programs.lazygit.enable = true;
}
