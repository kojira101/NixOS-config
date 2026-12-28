{ 
  config,
  lib,
  pkgs,
  inputs,
  ... }:


{
  # imports = [ ];
  options = { };
  config = { };
  networking.firewall = {
	enable = true;
  }
  environment.etc = {
	"resolve.conf".text = "nameserver 1.1.1.1\n";
  };
  networking.nftables.enable
	
}
