{ lib, pkgs, user, ... }: {
    imports = [
        #./hyprland.nix
        ./steam.nix
        ./vnc.nix
    ];
}