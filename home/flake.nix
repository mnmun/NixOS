{
  description = "home-manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-26.11";
    flake-utils.url = "github:numtide/flake-utils";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helix = {
      url = "github:helix-editor/helix/master";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      home-manager,
      helix,
      ...
    }:
    {
      makeHomeModule = userName: stateVersion: system: {
        imports = [
          home-manager.nixosModules.home-manager

          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;

              extraSpecialArgs = {
                inherit
                  system
                  helix
                  ;
              };

              users.${userName} = {
                imports = [
                  ./home.nix
                  ./git.nix
                  ./bash.nix
                  ./helix.nix
                  ./kitty.nix
                  ./syncthing.nix
                ];
                home = {
                  username = userName;
                  homeDirectory = "/home/${userName}";
                  stateVersion = stateVersion;
                };
              };
            };

            environment.systemPackages = [
              home-manager.packages.${system}.home-manager
            ];
          }
        ];
      };
    };
}
