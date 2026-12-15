{
  description = "B550";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-26.11";
    flake-utils.url = "github:numtide/flake-utils";

    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    keek = {
      url = "github:mnmun/keek/main";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-utils.follows = "flake-utils";
        git-hooks.follows = "git-hooks";
      };
    };

    gallery = {
      url = "github:mnmun/gallery/main";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-utils.follows = "flake-utils";
        git-hooks.follows = "git-hooks";
      };
    };

    scripts = {
      url = "./scripts";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-utils.follows = "flake-utils";
        git-hooks.follows = "git-hooks";
        keek.follows = "keek";
      };
    };

    helix.url = "github:helix-editor/helix/master";

    home = {
      url = "./home";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-utils.follows = "flake-utils";
        home-manager.follows = "home-manager";
        helix.follows = "helix";
      };
    };
  };

  outputs =
    {
      nixpkgs,
      home,
      scripts,
      keek,
      gallery,
      ...
    }:
    let
      stateVersion = "26.11";
    in
    {
      nixosConfigurations = {
        B550 = nixpkgs.lib.nixosSystem rec {
          system = "x86_64-linux";
          specialArgs = {
            inherit
              system
              stateVersion
              scripts
              keek
              gallery
              ;
          };
          modules = [
            ./host/hardware-configuration.nix
            ./host/configuration.nix
            (home.makeHomeModule "a" stateVersion system)
            (home.makeHomeModule "w" stateVersion system)
          ];
        };
      };
    };
}
