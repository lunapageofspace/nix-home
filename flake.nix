{
    description = "Home Manager configuration";
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
        nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.8.0";
        home-manager = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        plasma-manager = {
            url = "github:nix-community/plasma-manager";
            inputs.nixpkgs.follows = "nixpkgs";
            inputs.home-manager.follows = "home-manager";
        };
    };
    outputs = { self, nixpkgs, home-manager, plasma-manager, ... }@inputs:
    let

        baseModule = { ... }: {
            programs.home-manager.enable = true;
            imports = [
                inputs.nix-flatpak.homeManagerModules.nix-flatpak
                inputs.plasma-manager.homeModules.plasma-manager
                ./modules/shell
                ./modules/desktop
            ];
        };

        userModules = {
            elliana = { ... }: { imports = [ ./modules/elliana ]; };
            media   = { ... }: { imports = [ ./modules/media ]; };
        };

        mkShellHome = {
            username, 
            modules ? [],
            system ? "x86_64-linux",
            desktop ? null,
            hardware ? {},
            extra ? {},
            homeDirectory ? "/home/${username}",
        }: home-manager.lib.homeManagerConfiguration {
            pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
            extraSpecialArgs = {
                inherit inputs desktop hardware extra;
                user = username;
            };
            modules = [
                baseModule
                {
                    home.stateVersion = "26.05";
                    home.username = username;
                    home.homeDirectory = homeDirectory;
                    targets.genericLinux.enable = true;
                }
            ] ++ modules;
        };
    in {
        homeModules = {
            default = baseModule;
        } // userModules;
        homeConfigurations = 
            ( nixpkgs.lib.genAttrs
                [ "elliana" "ellianap" "ellianapadmin" ]
                (username: mkShellHome { inherit username; modules = [ userModules.elliana ]; })
            )
            //
            ( nixpkgs.lib.genAttrs
                [ "media" ]
                (username: mkShellHome { inherit username; modules = [ userModules.media ]; })
            )
            //
            {
                default = let
                    user = builtins.getEnv "USER";
                    home = builtins.getEnv "HOME";
                in
                if user == "" then
                    throw "homeConfigurations.default needs --impure (reads $USER/$HOME)"
                else
                    mkShellHome { username = user; homeDirectory = home; };
            };
    };
}
