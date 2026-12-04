{
  description = "NixOS config flake";

  outputs = inputs @ {
    self,
    nixpkgs,
    lanzaboote,
    ...
  }: let
    inherit (self) outputs;
    lib = nixpkgs.lib;
  in {
    inherit lib;
    nixosConfigurations = {
      marija = lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [./hosts/marija lanzaboote.nixosModules.lanzaboote];
      };

      buro = lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [./hosts/buro];
      };
    };

    formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.alejandra;
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    marija-cursors.url = "github:afriguez/marija-cursors";
    gamesentenceminer.url = "gitlab:afriguez/gsm-flake";
    herdr.url = "github:herdrdev/herdr";
    veadotube.url = "github:AugustoMegener/veadotube-mini-flake";
    anki-flake.url = "gitlab:afriguez/anki-flake";
    hytale-launcher.url = "github:JPyke3/hytale-launcher-nix";
  };
}
