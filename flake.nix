{
    description = "flake";
    
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		home-manager.url = "github:nix-community/home-manager";
		home-manager.inputs.nixpkgs.follows = "nixpkgs";
		zen-browser = {
			url = "github:youwen5/zen-browser-flake";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		# Niri
	   	niri = {
			url =  "github:sodiboo/niri-flake";
	        inputs.nixpkgs.follows = "nixpkgs";
	    };

		#Winapps
	    winapps = {
			url = "github:winapps-org/winapps";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		#lazyvim
		lazyvim.url = "github:pfassina/lazyvim-nix";
		
    };

	outputs = {nixpkgs, home-manager, lazyvim, ...} @ inputs: #if lazy vim is added, then add lazyvim after home-manager
	let
		lib = nixpkgs.lib;
		system = "x86_64-linux";
		pkgs = nixpkgs.legacyPackages.${system};

	in {
		nixosConfigurations = {
			imlost = lib.nixosSystem {
				inherit system;
				specialArgs = { inherit inputs; };
				modules = [ ./configuration.nix ];
        	}; 
		};
		homeConfigurations = {
			Sisyphus = home-manager.lib.homeManagerConfiguration {
				inherit pkgs;
				extraSpecialArgs = { inherit inputs; };
				modules = [ ./home.nix ];
			}; 
			
		};
    };
}

