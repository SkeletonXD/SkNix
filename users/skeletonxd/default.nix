{ pkgs, ... }:
{
  services.xserver.windowManager.hypr.enable = true;
  services.picom = {
    enable = true;
    backend = "glx";
    vSync = true;
    shadow = true;
    package = pkgs.picom-pijulius;
    settings = {
      corner-radius = 20;
      rounded-corners-exclude = [ "window_type = 'dock'" ];
      blur = {
        method = "dual_kawase";
        strength = 3;
      };
    };
  };

  users.users.skeletonxd = {
    isNormalUser = true;
    shell = pkgs.fish;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEu8GARqYQ9NiCuWrA8ObCnGLhVpiMj44t0+7AtBDlTe phone"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDWNuH010HhpeVi0FxJmkaREvS3OHRbcfyGKaxsmR9Ml sarkslaptop"
    ];
    extraGroups = [
      "wheel"
      "audio"
      "video"
      "render"
      "bluetooth"
      "input"
    ];
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    portal.configPackages = [ pkgs.gnome-session ];
  };

  home-manager.users.skeletonxd.imports = [
    ../common-home.nix
    ./hypr.nix
  ];
}
