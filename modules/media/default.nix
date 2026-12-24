{ inputs, lib, pkgs, user, ... }: {
    imports = [
        ./plasma.nix
        ./shortcuts.nix
        ./steam.nix
        ./vnc.nix
    ];
}