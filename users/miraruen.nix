{ pkgs, ... }:
{
  services.desktopManager.cinnamon.enable = true;
  services.cinnamon.apps.enable = true;

  users.users.miraruen = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "audio"
      "video"
      "render"
      "bluetooth"
      "input"
    ];
  };

  home-manager.users.miraruen.imports = [ ./common-home.nix ];
}
