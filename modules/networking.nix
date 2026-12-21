{
  networking = {
    hostName = "SKNix";
    networkmanager.enable = true;
    firewall = {
      enable = true;
      trustedInterfaces = [ "wt0" ];
    };
  };
  services.netbird.enable = true;
  services.openssh = {
    enable = true;
    settings = {
      KbdInteractiveAuthentication = false;
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };
}
