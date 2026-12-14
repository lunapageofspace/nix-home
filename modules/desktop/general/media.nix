{ pkgs, config, ... }: {
    services.mpd = {
        enable = true;
        playlistDirectory = "${config.xdg.userDirs.music}/Playlists";
        extraConfig = ''
            audio_output {
                type "pipewire"
                name "PipeWire Sound Server"
            }
        '';
    };
    services.mpd-mpris = {
        enable = true;
        settings = {
            mpd = {
                host = "127.0.0.1";
                port = 6600;
            };
        };
    };
    home.packages = with pkgs; [
        euphonica # A graphical mpd client written in rust
    ];
}