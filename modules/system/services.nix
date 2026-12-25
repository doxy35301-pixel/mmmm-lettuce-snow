{ pkgs, ... }:

{
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;
    extraArgs = [
      "-g"
      "--avoid"
      "^(steam|gamescope|wine|.*\\.exe|prismlauncher)$"
    ];
  };

  # Auto process scheduler optimization (elevates games/multimedia priorities)
  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
    rulesProvider = pkgs.ananicy-rules-cachyos;
  };

  # sched_ext scheduler: LAVD is tuned for latency-critical workloads (games),
  # giving smoother frame pacing than the default EEVDF/BORE scheduler.
  services.scx-loader = {
    enable = true;
    config.default_sched = "scx_lavd";
  };

  systemd.services = {
    NetworkManager-wait-online.enable = false;
    ModemManager.enable = false;
    systemd-oomd.enable = false;
  };
}
