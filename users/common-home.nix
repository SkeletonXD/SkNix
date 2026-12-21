{
  programs = {
    helix = {
      defaultEditor = true;
      extraConfig = "theme = \"zed_onedark\"";
    };

    kitty = {
      enable = true;
      settings = {
        background_opacity = "0.4";
        dynamic_background_opacity = true;
      };
    };
  };
  home.stateVersion = "25.11";
}
