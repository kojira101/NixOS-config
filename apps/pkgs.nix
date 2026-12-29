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
	#emacs
  	dig
	tmux
	#neovim
	wget
	htop
	fastfetch
	gcc
	gdb
	python3
	ltspice
	wine
	openssl
	xxd
	kitty

 	qemu
  	syncthing
    clang
  	gnuradio
  	darktable
  	# micro
  	krita
  	chromium
  	# rstudio
  	wireshark
  	jupyter
  	ghidra
	# arduino
	terraform
	ansible
  
  	obsidian
  	discord
  	spotify
  	keepassxc
  	signal-desktop
  	libreoffice-qt
	zathura  
	inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
