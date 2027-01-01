{ inputs, config, pkgs, ... }:
# Home manager

{
  imports = [ inputs.lazyvim.homeManagerModules.default ];
  programs.lazyvim = {
	enable = true;
	configFiles = ./LazyVim;
  };

  home.username = "Sisyphus";
  home.homeDirectory = "/home/Sisyphus";
  home.stateVersion = "25.11"; # Please read the comment before changing.
  nixpkgs.config.allowUnfree = true;
  fonts.fontconfig.enable = true;

  home.packages = with pkgs;[
	  nerd-fonts.jetbrains-mono
    texliveMedium
    zathura
    #emacs 
    dig
    gcc
    # gdb
    python3
    ltspice
    wine
    xxd
    syncthing
    # clang-tools
    gnuradio
    darktable
    krita
    #rstudio
    wireshark
    # jupyter
    ghidra
    terraform
    ansible

    obsidian
    discord
    spotify
    keepassxc
    signal-desktop
    libreoffice-qt
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

  ];
  home.file = {
  };
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  programs.bash = {
	  enable = true;
	  shellAliases = {
	  	ll = "ls -l";
	  	".." = "cd ..";
      rebuild = "sudo nixos-rebuild switch && home-manager switch --flake ~./dotfiles";
	  };
  };

  programs.home-manager.enable = true;
}
