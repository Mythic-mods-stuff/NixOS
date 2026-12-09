{
  description = "Sigma Flake";
    
    inputs = {
      nixpkgs.url = "nixpkgs/nixos-unstable";
	    home-manager.url = "github:nix-community/home-manager/master";
	    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    };

    outputs = { self, nixpkgs, home-manager, ... }:
      let
        lib = nixpkgs.lib;
      in {
        nixosConfigurations = {
          nixos = lib.nixosSystem {
            system = "x86_64-linux";
            modules = [ ./configuration.nix ];
	  	    };
	      };

	      homeConfigurations = {
	        user = home-manager.lib.homeManagerConfiguration {
	      	  pkgs = nixpkgs.legacyPackages."x86_64-linux";
		        modules = [ ./home.nix ];
          };
        };
      };
}
