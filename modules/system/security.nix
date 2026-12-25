{ pkgs, ... }:

{
  security.doas = {
    enable = true;

    extraRules = [
      {
        users = [ "doxy" ];
        persist = true;
      }
    ];
  };

  security.sudo.enable = false;

  security.rtkit.enable = true;

  security.pam.loginLimits = [
    {
      domain = "@wheel";
      item = "rtprio";
      type = "-";
      value = "99";
    }
    {
      domain = "@wheel";
      item = "nofile";
      type = "-";
      value = "1048576"; # Essential for Wine/Proton Esync/Fsync and heavy game file counts
    }
    {
      domain = "@wheel";
      item = "memlock";
      type = "-";
      value = "unlimited"; # Allows games and PipeWire to lock memory pages into RAM
    }
  ];

  environment.shellAliases = {
    sudo = "doas";
  };
}
