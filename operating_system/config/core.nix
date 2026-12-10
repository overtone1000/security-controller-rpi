{ config, pkgs, ... }:
{
  nix.settings.trusted-public-keys = [
    builder:+wDdLYeOirPqxBM4B2dv06mcpSim4UY7IqmvwqCtPmA=
  ];

  systemd.services."security-controller-core" = {
    wants = [ 
      "network-online.target"
    ];
    requires = [
      "network.target"
    ];
    wantedBy = [
      "default.target"
    ];
    serviceConfig = {
      ExecStart = "/etc/security-controller-core/bin/security-controller-core";
      EnvironmentFile = "/etc/security-controller-core/.env";
      Restart = "always";
      RestartSec = "15s";
      Type = "exec";
      User = "security-controller-core"; #needs to be run as kiosk as this is the run directory targeted in the backend
      AmbientCapabilities= [ "CAP_NET_BIND_SERVICE "]; #allow binding of low ports
    };
  };
}
