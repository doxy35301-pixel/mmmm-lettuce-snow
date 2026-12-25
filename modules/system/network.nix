{
  networking = {
    hostName = "nixos";

    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
    };

    firewall = {
      enable = true;

      allowedTCPPorts = [
        25565
      ];

      allowedUDPPortRanges = [
        {
          from = 45000;
          to = 65535;
        }
      ];
    };
  };

  services.resolved = {
    enable = true;

    settings.Resolve = {
      DNS = [
        "1.1.1.1"
        "1.0.0.1"
      ];

      DNSOverTLS = "opportunistic";
      DNSSEC = "false";
    };
  };
}
