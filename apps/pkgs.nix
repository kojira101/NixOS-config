{pkgs, 
inputs, 
... }:
{
  nix.settings.experimental-features = ["nix-command" "flakes"];
  nixpkgs.config.allowUnfree = true;
  
  programs.virt-manager.enable = true;
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  nixpkgs.config.permittedInsecurePackages = [
  	"electron-38.8.4"
	];

  environment.systemPackages = with pkgs; [
	qemu
	vim
	emacs

 	qemu
  	vim
  	emacs
  	neovim
  	wget
  	htop
  	fastfetch
  	syncthing
  	gcc
    gdb
    clang
    python3
  	gnuradio
  	darktable
  	# micro
  	krita
  	chromium
  	# rstudio
  	wireshark
  	jupyter
  	ghidra
  
  	dig
  
  	obsidian
  	discord
  	spotify
  	keepassxc
  	signal-desktop
  	libreoffice-qt
  
  
	inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
