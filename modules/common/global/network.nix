{ ... }:

{
  networking = {
    networkmanager.enable = false;
    defaultGateway = {
      address = "10.0.0.1";
    };
    firewall.enable = false;
    nameservers = [
      "1.1.1.2"
      "9.9.9.9"
      "8.8.8.8"
      # TODO: Remove and/or modularize this (for people not on comcast)
      "75.75.75.75"
    ];
  };
}
