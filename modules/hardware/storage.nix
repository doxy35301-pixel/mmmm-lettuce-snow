{
  fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/6d05d176-d80f-48ca-86f3-06718976b54c";
    fsType = "ext4";
    options = [
      "nofail"
      "noatime"
    ];
  };

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 8192;
    }
  ];

  services.fstrim.enable = true;

  programs.nh = {
    enable = true;

    clean = {
      enable = true;
      extraArgs = "--keep-since 4d --keep 3";
    };

    flake = "/etc/nixos";
  };
}
