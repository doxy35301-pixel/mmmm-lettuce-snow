{ lib, ... }:
{
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "discord-phoenix"
    ];

  programs.nixcord = {
    enable = true;
    user = "doxy";

    discord = {
      electron.enable = false;
      phoenix = {
        enable = true;
        clientMod = "sunbird";
      };
    };

    config.plugins.sunbird = {
      call-timer.enable = true;
    };
  };
}
