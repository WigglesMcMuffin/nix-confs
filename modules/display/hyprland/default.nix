{
  pkgs,
  ...
}: {
  imports = [
    ../../common/optional/wayland.nix
  ];

  programs = {
    uwsm.enable              = false;
    hyprland.enable          = true;
    hyprland.withUWSM        = false;
    hyprland.xwayland.enable = true;
  };

  environment = {
    sessionVariables.NIXOS_OZONE_WL = "1";

    systemPackages = with pkgs; [
      waybar
      swaynotificationcenter
      grim
      slurp
      satty
    ];
  };
}
