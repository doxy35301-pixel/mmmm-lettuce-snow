{ pkgs, inputs, ... }:

{
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    telegram-desktop vlc qbittorrent
    prismlauncher protonplus kid3 protonup-qt
    git curl wget kdotool sassc libva-utils
    fetch imagemagick ffmpeg mesa-demos cpu-x mangohud
    gpu-screen-recorder-ui
    opencode-desktop
    inputs.quadra.packages.${pkgs.stdenv.hostPlatform.system}.quadra
    adwaita-icon-theme
  ];
}
