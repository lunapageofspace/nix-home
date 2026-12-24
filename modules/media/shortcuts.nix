{ pkgs, ... }: {
  xdg.desktopEntries.jellyfin-vivaldi = {
    terminal = false;
    type = "Application";
    name = "Jellyfin";
    icon = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/homarr-labs/dashboard-icons/refs/heads/main/svg/jellyfin.svg";
      sha256 = "sha256-f1PPCD27MRnsjFrL2AScUDMidhfkYVQPcFkawQkSQwY="; # replace with real hash
    };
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
    icon = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/homarr-labs/dashboard-icons/refs/heads/main/svg/youtube.svg";
      hash = "sha256-MgriIMU6YSbagar2gD2MgTg3vKqV853PX3WTIzV0ZnM=";
    };
    comment = "Launch YouTube in Vivaldi fullscreen";
    exec = "flatpak run com.vivaldi.Vivaldi --start-fullscreen --app=https://youtube.com";
    categories = [ "AudioVideo" "Video" "Player" "Network" ];
    settings = {
      StartupWMClass = "vivaldi-stable";
    };
  };
}