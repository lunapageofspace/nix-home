{ pkgs, inputs, ... }: {
    imports = [ inputs.plasma-manager.homeModules.plasma-manager ];
    home.packages = [
        pkgs.tela-icon-theme
    ];
    programs.plasma = {
        enable = true;
        workspace = {
            iconTheme = "Tela";
        };
    };
}