{ pkgs, ... }:

{
  programs.gamemode = {
    enable = true;
    enableRenice = true;
    settings = {
      general = {
        renice = 10;
        inhibit_screensaver = 1;
        # Force the CPU to max frequency while a game runs, then restore.
        desiredgov = "performance";
        defaultgov = "powersave";
      };
      gpu = {
        apply_gpu_optimisations = "accept-responsibility";
        gpu_device = 0;
        nv_powermode_level = 1; # Prefer Maximum Performance on Nvidia GPU
      };
      custom = {
        start = "${pkgs.libnotify}/bin/notify-send -a 'GameMode' 'GameMode' 'Performance optimizations active' -i preferences-system-performance";
        end = "${pkgs.libnotify}/bin/notify-send -a 'GameMode' 'GameMode' 'Standard performance restored' -i preferences-system-performance";
      };
    };
  };

  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };
}
