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

  fonts.fontconfig.enable = true;
  home.packages = [
	pkgs.nerd-fonts.jetbrains-mono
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
	};
  };

  programs.home-manager.enable = true;
}
