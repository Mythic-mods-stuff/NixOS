{
  services.hyprpaper = {
    enable = true;

    settings = {
      splash = false;
      ipc = true;

      wallpaper = [
        {
          monitor = "";
          path = "/home/user/nix/modules/assets/wallpapers/Cloudy_Quasar_1.png";
          fit_mode = "cover";
        }
      ];
    };
  };
}
