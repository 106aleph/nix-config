{ config, inputs, ... }:

{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia.enable = true;

  # ベース設定はリポジトリで管理（編集で即反映）。GUI の変更は ~/.local/state/noctalia/settings.toml に入り、こちらより優先
  xdg.configFile."noctalia/config.toml".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-config/home/noctalia/config.toml";
}
