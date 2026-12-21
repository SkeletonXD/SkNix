{ ... }:
{
  services.udisks2.enable = true;
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
    xkb = {
      layout = "us,ru";
      options = "grp:win_space_toggle";
    };
  };
  services.displayManager.ly.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
}
