{ pkgs, ... }: {
    services.mpd = {
        enable = true;
        playlistDirectory = "${xdg.userDirs.music}/Playlists";
    };
    home.packages = with pkgs; [
        euphonica # A graphical mpd client written in rust
    ];
}