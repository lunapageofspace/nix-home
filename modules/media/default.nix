{ lib, pkgs, user, ... }: {
    imports = [
        ./shortcuts.nix
        ./steam.nix
        ./vnc.nix
    ];
}