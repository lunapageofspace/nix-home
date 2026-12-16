{ lib, pkgs, user, ... }: {
    imports = [
        ./hyprland.nix
        ./kodi.nix
        ./steam.nix
    ];
}