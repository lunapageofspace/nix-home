{ pkgs, ... }: {
  xdg.desktopEntries.jellyfin-vivaldi = {
    terminal = false;
    type = "Application";
    name = "Jellyfin";
    icon = "jellyfin";
    comment = "Launch Jellyfin in Vivaldi fullscreen";
    exec = "flatpak run com.vivaldi.Vivaldi --start-fullscreen --app=https://jellyfin.zynthovian.xyz";
    categories = [ "AudioVideo" "Video" "Player" "Network" ];
    settings = {
      StartupWMClass = "vivaldi-stable";
    };
  };
  xdg.desktopEntries.youtube-vivaldi = {
    terminal = false;
    type = "Application";
    name = "YouTube";
    icon = "youtube";
    comment = "Launch YouTube in Vivaldi fullscreen";
    exec = "flatpak run com.vivaldi.Vivaldi --start-fullscreen --app=https://youtube.com";
    categories = [ "AudioVideo" "Video" "Player" "Network" ];
    settings = {
      StartupWMClass = "vivaldi-stable";
    };
  };
}