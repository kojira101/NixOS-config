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
    };

	outputs = {nixpkgs, home-manager, ...} @ inputs:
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
				modules = [ ./home.nix ];
			}; 
			
		};
    };
}

