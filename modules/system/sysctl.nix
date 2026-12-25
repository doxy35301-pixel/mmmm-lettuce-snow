{
  boot.kernel.sysctl = {
    "kernel.dmesg_restrict" = 1;
    "kernel.yama.ptrace_scope" = 1;
    "kernel.sysrq" = 438;

    # Memory & Game caching optimizations
    "vm.max_map_count" = 2147483642;       # SteamOS/Valve standard for modern games (prevents crashes in heavy memory games)
    "vm.swappiness" = 100;                 # zswap is enabled: compress cold pages instead of hitting the disk swapfile
    "vm.page-cluster" = 0;                 # Fault in single zswap pages (lower swap-in latency, less stutter)
    "vm.watermark_scale_factor" = 125;     # Wake kswapd earlier, avoids full-stop direct reclaim during loads
    "vm.watermark_boost_factor" = 0;       # No bursty reclaim spikes on a desktop/gaming box
    "vm.vfs_cache_pressure" = 50;          # Retain directory/inode cache longer for faster asset loading
    "vm.dirty_ratio" = 10;                 # Prevent long disk write stalls during background saves/downloads
    "vm.dirty_background_ratio" = 5;

    "fs.file-max" = 2097152;
    # Modded games and Steam/Proton can exhaust the default inotify limits.
    "fs.inotify.max_user_watches" = 524288;
    "fs.inotify.max_user_instances" = 1024;

    "net.ipv4.conf.all.rp_filter" = 1;

    # Network latency optimizations for multiplayer
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_slow_start_after_idle" = 0; # Don't reset TCP window size after short idle gaps in multiplayer games
    "net.ipv4.tcp_fastopen" = 3;
    "net.core.somaxconn" = 8192;
    "net.core.netdev_max_backlog" = 16384;
  };
}
