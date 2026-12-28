{ inputs, config, pkgs, ... }:
# Home manager

{
  imports = [ inputs.lazyvim.homeManagerModules.default ];
  programs.lazyvim.enable = true;

  home.username = "Sisyphus";
  home.homeDirectory = "/home/Sisyphus";
  home.stateVersion = "25.11"; # Please read the comment before changing.
  home.packages = [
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

 home.file."~/.vimrc".text = ''
 nmap ; :
 inoremap jj <Esc>
 set relativenumber
 set tabstop=4
 syntax on
 '';
  # home.file"~/.vimrc".source - ./vimrc not sure how this one works
  





  programs.home-manager.enable = true;
}
