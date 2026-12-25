{ pkgs, lib, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_cachyos-rc;


boot.loader.efi.canTouchEfiVariables = true;
boot.loader.systemd-boot.enable = lib.mkForce false;

boot.lanzaboote = {
enable = true;
pkiBundle = "/var/lib/sbctl";
autoGenerateKeys.enable = true;
autoEnrollKeys.enable = true;
};

boot.initrd.kernelModules = [
"nvidia"
"nvidia_modeset"
"nvidia_uvm"
"nvidia_drm"
];

# NT synchronization primitives: Proton/Wine use this instead of esync/fsync,
# which cuts a lot of CPU overhead in Windows games (better 1% lows).
boot.kernelModules = [ "ntsync" ];
services.udev.extraRules = ''
KERNEL=="ntsync", MODE="0666"
'';

boot.zswap = {
enable = true;
compressor = "zstd";
maxPoolPercent = 20;
};

boot.kernelParams = [
"nvidia_drm.fbdev=1"
"nvidia.NVreg_PreserveVideoMemoryAllocations=1"
"transparent_hugepage=madvise"
"preempt=full"
"nowatchdog"
"intel_iommu=on"
"iommu=pt"
];

boot.blacklistedKernelModules = [
"dccp"
"sctp"
"rds"
"tipc"
"cramfs"
"freevxfs"
"jffs2"
"hfs"
"hfsplus"
"intel_oc_wdt"
"ip6_tunnel"
"tunnel6"
];
}
