{ inputs, pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };
  users.users.Sisyphus.extraGroups = [ "kvm" ];
  boot.kernelModules = ["ip_tables" "iptable_nat" ];

  # winapps
  environment.systemPackages = with pkgs; [
	freerdp
	iproute2
	libnotify
	netcat
	dialog
	inputs.winapps.packages."${system}".winapps
	inputs.winapps.packages."${system}"."winapps-launcher"
  ];

  nix.settings = {
	substituters = [ "https://winapps.cachix.org/" ];
	trusted-public-keys = [ "winapps.cachix.org-1:HI82jWrXZsQRar/PChgIx1unmuEsiQMQq+zt05CD36g=" ];
	trusted-users = [ "Sisyphus" ];
  };
  # other applications
}
