{pkgs, inputs, ... }:
{
  nix.settings.experimental-features = ["nix-command" "flakes"];
  nixpkgs.config.allowUnfree = true;

  programs.virt-manager.enable = true;
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  nixpkgs.config.permittedInsecurePackages = [
  	"electron-38.8.4"
	];
  programs.direnv = {
	enable = true;
	nix-direnv.enable = true;
  };
   users.users.Sisyphus.extraGroups = [ "libvirtd" ];
  environment.systemPackages = with pkgs; [
    vim
    tmux
    wget
    htop
    fastfetch
    openssl
    kitty
    qemu
	  #micro 
  ];
}
