{ pkgs, inputs, ... }:

{
  #----------[NIX CONFIGURATION]------------------------------------------------
  nixpkgs.config = {
    allowUnfree = true;
    nvidia.acceptLicense = true;
  };
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 7d";
    };
    package = pkgs.lix;
  };

  #---------------[BOOT]--------------------------------------------------------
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
      memtest86.enable = true;
    };
  };
  #-------------[SECURITY]------------------------------------------------------
  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };
  #-------------[NETWORK]-------------------------------------------------------
  networking = {
    hostName = "SKNix";
    networkmanager.enable = true;
    firewall = {
      enable = true;
      trustedInterfaces = [ "wt0" ];
    };
  };
  services.netbird.enable = true;
  #-------------[LOCALE]--------------------------------------------------------
  time.timeZone = "Europe/Moscow";
  time.hardwareClockInLocalTime = true;
  i18n.defaultLocale = "ru_RU.UTF-8";
  i18n.extraLocaleSettings = {
    LC_TIME = "en_US.UTF-8";
  };
  console = {
    font = "cyr-sun16";
    useXkbConfig = true;
  };
  #------------[SERVICES]-------------------------------------------------------
  services = {
    cinnamon.apps.enable = true;
    openssh = {
      enable = true;
      settings = {
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };
    flatpak = {
      enable = true;
      uninstallUnmanaged = true;
      update.onActivation = true;
      packages = [
        "app.zen_browser.zen"
        "net.davidotek.pupgui2"
        "com.usebottles.bottles"
        "com.vysp3r.ProtonPlus"
        "org.vinegarhq.Sober"
        "moe.launcher.an-anime-game-launcher"
      ];
    };
    udisks2.enable = true;
  };
  #------------[GRAPHICS]-------------------------------------------------------
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
    windowManager.hypr.enable = true;
    xkb = {
      layout = "us,ru";
      options = "grp:win_space_toggle";
    };
  };
  services.desktopManager.cinnamon.enable = true;
  services.displayManager.ly.enable = true;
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
  #-------------[AUDIO]---------------------------------------------------------
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  #------------[SOFTWARE]-------------------------------------------------------
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
  xdg.portal.configPackages = [ pkgs.gnome-session ];
  environment.systemPackages = with pkgs; [
    simple-scan
    helix
    kitty
    obsidian
    ffmpeg-headless
    ayugram-desktop
    git
    tmux
    inputs.elyprism.packages.${stdenv.hostPlatform.system}.default
    onlyoffice-desktopeditors
  ];
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  programs = {
    steam = {
      enable = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
    };
    mtr.enable = true;
    throne = {
      enable = true;
      tunMode = {
        setuid = true;
        enable = true;
      };
    };
    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-vcs-plugin
        thunar-media-tags-plugin
        thunar-volman
      ];
    };
    firejail.enable = true;
    gamemode.enable = true;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
    fish.enable = true;
  };
  hardware.nvidia.nvidiaSettings = false;
  #-------------[SYSTEM]--------------------------------------------------------
  system = {
    stateVersion = "25.11";
  };
}
