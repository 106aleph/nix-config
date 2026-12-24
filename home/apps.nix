{ pkgs, ... }:

{
  home.packages = with pkgs; [
    moonlight-qt
    discord
    loupe
    (callPackage ../pkgs/sardry/package.nix { }) # Matrix クライアント
  ];
}
