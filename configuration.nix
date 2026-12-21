{
  imports = [
    ./hardware-configuration.nix

    ./modules/nix.nix
    ./modules/boot.nix
    ./modules/networking.nix
    ./modules/locale.nix
    ./modules/desktop.nix
    ./modules/packages.nix
    ./modules/programs.nix

    ./users/skeletonxd
    ./users/miraruen.nix
  ];

  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  system.stateVersion = "25.11";
}
