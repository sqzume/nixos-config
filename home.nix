{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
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
    pkgs-unstable.osu-lazer-bin
    pkgs-unstable.claude-code
    obsidian
    discord
    anki
    nodejs
    unzip
  ];

  programs.kitty.enable = true;
  programs.gh.enable = true;
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "sqzume";
        email = "173809390+sqzume@users.noreply.github.com";
      };
      init = {
        defaultBranch = "main";
      };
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

  programs.fish.enable = true;
  programs.man.generateCaches = false; # ~/.manpath を作らせない

  xdg.enable = true;
  home.preferXdgDirectories = true;
  home.pointerCursor.dotIcons.enable = false;
  gtk.gtk2.configLocation = "${config.xdg.configHome}/gtk-2.0/gtkrc";
  home.sessionVariables = {
    CLAUDE_CONFIG_DIR = "${config.xdg.configHome}/claude";
    NPM_CONFIG_CACHE = "${config.xdg.cacheHome}/npm";
    NPM_CONFIG_USERCONFIG = "${config.xdg.configHome}/npm/npmrc";
    CUDA_CACHE_PATH = "${config.xdg.cacheHome}/nv";
  };

  # 使っていないアプリのテーマを生成しない
  stylix.targets = {
    xresources.enable = false;
    sxiv.enable = false;
    gtk.flatpakSupport.enable = false;
    blender.enable = false;
    forge.enable = false;
    gedit.enable = false;
    gtksourceview.enable = false;
    gdu.enable = false;
    vencord.enable = false;
    gnome.enable = false;
  };
}
