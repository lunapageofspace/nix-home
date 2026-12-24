{ pkgs, ... }: {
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