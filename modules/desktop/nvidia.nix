{ config, pkgs, ... }:

{
services.xserver.videoDrivers = [ "nvidia" ];

hardware.graphics = {
enable = true;
enable32Bit = true;
extraPackages = with pkgs; [
nvidia-vaapi-driver
];
extraPackages32 = with pkgs.pkgsi686Linux; [
nvidia-vaapi-driver
];
};

hardware.nvidia = {
package = pkgs.nvidia_cachyos-rc;
open = true; #false untill nvidia fixes stuff
modesetting.enable = true;
nvidiaSettings = false;
powerManagement.enable = true;
powerManagement.finegrained = false;
};

# NVreg_UsePageAttributeTable: faster CPU->GPU memory writes (write-combining).
# NVreg_InitializeSystemMemoryAllocations=0: skips zeroing VRAM allocations.
boot.kernelParams = [
"nvidia.NVreg_UsePageAttributeTable=1"
"nvidia.NVreg_InitializeSystemMemoryAllocations=0"
];

environment.sessionVariables = {
LIBVA_DRIVER_NAME = "nvidia";
NVD_BACKEND = "direct";

# Keep a large GL shader cache and don't prune it, reduces stutter in
# OpenGL titles (older games and some emulators).
__GL_SHADER_DISK_CACHE_SKIP_CLEANUP = "1";
__GL_SHADER_DISK_CACHE_SIZE = "8589934592";
};

}
