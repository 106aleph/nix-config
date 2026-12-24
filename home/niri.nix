{ config, ... }:

{
  # ~/nix-config/home/niri/config.kdl を直接リンク（編集すると rebuild なしで即反映）
  xdg.configFile."niri/config.kdl".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-config/home/niri/config.kdl";

  # TTY1 ログインで niri を自動起動（-l 必須：ないと niri-session が自分を再実行して無限ループ）
  programs.bash.profileExtra = ''
    if [ -z "$WAYLAND_DISPLAY" ] && [ -z "$NIRI_AUTOSTART" ] && [ "$(tty)" = /dev/tty1 ]; then
      export NIRI_AUTOSTART=1
      exec niri-session -l
    fi
  '';
}
