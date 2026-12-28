{ config, lib, pkgs, inputs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      # ./general-applications.nix
	  #./apps/niri.nix
	  ./apps/gnome.nix
	  ./apps/pkgs.nix
	  ./apps/tailscale.nix
	  ./apps/docker.nix
	  #./firewall/firewall.nix
    ];

  environment.pathsToLink = [ "/share/applications" "/share/icons" "/share/pixmaps" ];
  programs.dconf.enable = true;
   
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "imlost";
  networking.networkmanager.enable = true;

  time.timeZone = "America/New_York";
  
  services.openssh.enable = true;

  programs.ssh.askPassword = lib.mkForce "";
  
  programs.steam = {
    enable = true;
	remotePlay.openFirewall=true;
  };

   users.users.Sisyphus= {
     isNormalUser = true;
     extraGroups = [ "wheel" "networkmanager" ]; # Enable ‘sudo’ for the user.
     packages = with pkgs; [
       tree
       git
     ];
   };

  system.stateVersion = "25.11"; 

}

