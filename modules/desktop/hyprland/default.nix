{ pkgs, config, ... }: let
    configs = {
        hypr = "hypr";
        waybar = "waybar";
    };
in {
    imports = [
        ./hyprland.nix
        ./kitty.nix
        ./fonts.nix
        ./gtk.nix
        ./qt.nix
        ./cursor.nix
    ];
    #xdg.configFile = (builtins.mapAttrs ( name: subpath: {
    #    source = ./config/${subpath};
    #    recursive = true;
    #}) configs );
}