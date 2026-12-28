{pkgs, ...}:
{
  boot = {
    tmp = {
      useTmpfs = true;
      cleanOnBoot = true;
    };
    loader.timeout = 5;
    loader.grub = {
      enable = true;
      device = "/dev/sdb";
      timeoutStyle = "menu";
      configurationLimit = 10;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };
}
