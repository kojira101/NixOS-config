{ pkgs, inputs, ... }:
{
  # Disable the X11 windowing system.
  services.xserver.enable = false;
  # Enable the GNOME Desktop Environment.
  #services.displayManager.gdm.enable = true;
  services.displayManager.sddm = {
	enable = true;
	wayland.enable= true;
  };
  #services.displayManager.autoLogin = true;
  #services.displayManager.autoLogin = "Sisyphus";
  services.desktopManager.gnome.enable = true;
  # Remove unneeded gnome packages
  environment.gnome.excludePackages = with pkgs; [
    #baobab      # disk usage analyzer
    cheese      # photo booth
    #eog         # image viewer
    epiphany    # web browser
    #gedit       # text editor
    #simple-scan # document scanner
    #totem       # video player
    yelp        # help viewer
    #evince      # document viewer
    #file-roller # archive manager
    geary       # email client
    #seahorse    # password manager

    # these should be self explanatory
    #gnome-calculator
    gnome-calendar
    #gnome-characters
    #gnome-clocks
    gnome-contacts
    #gnome-font-viewer
    gnome-logs
    gnome-maps
    gnome-music
    #gnome-photos
    #gnome-screenshot
    #gnome-system-monitor
    gnome-weather
    gnome-disk-utility
    gnome-connections
    gnome-tour
  ];

  programs.dconf.profiles.user.databases = [
    {
      settings = {
        "org/gnome/mutter" = {
          experimental-features = [
            "scale-monitor-framebuffer" 
            "variable-refresh-rate"
            "xwayland-native-scaling"
          ];
        };
      };
    }
  ];
}
