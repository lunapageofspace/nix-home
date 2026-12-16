{ pkgs, ... }: let
  kodi = pkgs.kodi-wayland.withPackages (p: with p; [
    jellyfin
    osmc-skin
  ]);
in {
  home.packages = [ kodi ];
}