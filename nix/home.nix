# Home Manager config for toki. Grows one config at a time.
{ pkgs, ... }:

{
  home.username = "toki";
  home.homeDirectory = "/home/toki";

  # Set once, to the release you start on. Do not bump on upgrade.
  home.stateVersion = "26.11";

  # Spotifast scans ~/.local/share/fonts itself instead of asking
  # fontconfig, so give it the CJK font there permanently.
  # home.file.".local/share/fonts/NotoSansCJK-VF.otf.ttc".source =
  #  "${pkgs.noto-fonts-cjk-sans}/share/fonts/opentype/noto-cjk/NotoSansCJK-VF.otf.ttc";
  xdg.configFile."kitty/kitty.conf".source = ../config/kitty/kitty.conf; # kitty config
  xdg.configFile."fastfetch/config.jsonc".source = ../config/fastfetch/config.jsonc; # fastfetch config
  xdg.configFile."fastfetch/imgs".source = ../config/fastfetch/imgs; # fastfetch logo images
  home.file.".local/share/wallpapers".source = ../share/wallpapers; # wallpapers
  home.file.".local/share/sounds".source = ../share/sounds; # system sounds
  home.file.".icons".source = ../cursor; # cursor
  home.file.".local/share/fonts".source = ../share/fonts; # fonts

  programs.home-manager.enable = true;
}
