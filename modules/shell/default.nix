{ pkgs, ... }: {
  imports = [
    ./bat.nix
    ./direnv.nix
    ./env.nix
    ./git.nix
    ./gpg.nix
    ./lsd.nix
    ./nvim.nix
    ./yazi.nix
    ./zellij.nix
    ./zsh.nix
  ];
  home.packages = with pkgs; [
    skim fd perl yt-dlp file
    mergerfs-tools mergerfs
  ];
}