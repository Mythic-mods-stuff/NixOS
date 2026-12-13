{
  description = "NixOS config with a Voidarc-inspired Hyprland desktop port";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Helium Browser packaged as a Nix flake.
    helium = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Otter Launcher is built from its upstream flake.
    otter-launcher = {
      url = "github:kuokuo123/otter-launcher";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    # VoidBar's QML source is a plain source input, not a NixOS system config.
    voidbar = {
      url = "git+https://git.voidarc.co.uk/voidarc/quickshell";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      helium,
      otter-launcher,
      voidbar,
      ...
    }:
    let
      lib = nixpkgs.lib;
      system = "x86_64-linux";
    in
    {
      nixosConfigurations.nixos = lib.nixosSystem {
        inherit system;
        modules = [ ./configuration.nix ];
      };

      homeConfigurations.user = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};

        extraSpecialArgs = {
          heliumPackage = helium.packages.${system}.default;
          otterLauncher = otter-launcher.packages.${system}.default;
          voidbarConfig = voidbar;
        };

        modules = [ ./home.nix ];
      };
    };
}
