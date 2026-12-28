{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    btop
    tux-manager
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

  services.flatpak = {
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
}
