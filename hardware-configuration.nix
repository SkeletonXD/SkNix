{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "uhci_hcd" "ehci_pci" "ahci" "xhci_pci" "uas" "usbhid" "sd_mod" "sr_mod" ];
  boot.kernelModules = [ "ntsync" ];
  boot.extraModulePackages = [ ];
  boot.blacklistedKernelModules = [ "simpledrm" ];

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/5afe0695-7bb4-4c67-bf1e-2dfdc7f65759";
      fsType = "btrfs";
      options = [ "subvol=nixroot" "compress=zstd" "noatime" "autodefrag" ];
    };

  fileSystems."/nix" =
    { device = "/dev/disk/by-uuid/5afe0695-7bb4-4c67-bf1e-2dfdc7f65759";
      fsType = "btrfs";
      options = [ "subvol=nix" "compress=zstd" "noatime" "autodefrag"];
    };

  swapDevices = [ ];
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100;
  };
  powerManagement.enable = true;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  services.blueman.enable = true;
  hardware = {
    block.defaultScheduler = "bfq";
    enableAllHardware = true;
    enableAllFirmware = true;
    cpu.intel.updateMicrocode = true;
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [ nvidia-vaapi-driver egl-wayland ];
      extraPackages32 = with pkgs; [
        nvidia-vaapi-driver];
    };
    nvidia = {
      package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
      modesetting.enable = true;
      nvidiaSettings = false;
      powerManagement = {
        enable = false;
        finegrained = false;
      };
    };
    bluetooth = {
      enable = true;
      powerOnBoot = false;
      settings = {
        General = {
          Experimental = true;
          FastConnectable = true;
        };
        Policy.AutoEnable = true;
      };
    };
  };
}
