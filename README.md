## 構成

```
.
├── flake.nix
├── flake.lock
├── .gitignore
├── hosts/
│   └── x13/                  # ホスト固有設定
│       ├── default.nix
│       └── hardware-configuration.nix
├── modules/                  # NixOS モジュール
│   ├── base.nix
│   ├── nix.nix
│   ├── hardware.nix
│   ├── desktop.nix
│   ├── input.nix
│   ├── files.nix
│   ├── smb.nix
│   ├── chrome.nix
│   ├── editor.nix
│   ├── tailscale.nix
│   └── mic-relay.nix
├── pkgs/                     # 自前パッケージ
│   └── sardry/
│       ├── package.nix
│       ├── source.json
│       └── update.sh
└── home/                     # home-manager
    ├── default.nix
    ├── git.nix
    ├── niri.nix
    ├── noctalia.nix
    ├── apps.nix
    ├── media.nix
    ├── mime.nix
    ├── cursor.nix
    ├── serial.nix
    ├── noctalia/
    │   └── config.toml
    └── niri/
        └── config.kdl
```
