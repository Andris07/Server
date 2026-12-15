{
  # Base repository: flake.lock is intentionally not committed.
  # Always build with a `path:` reference, see README.md.
  description = "Andris's NixOS server base configuration";

  inputs =
  {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager =
    {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko =
    {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hermes-agent =
    {
      url = "github:NousResearch/hermes-agent";
      inputs.nixpkgs.url = "github:NixOS/nixpkgs/f9a75f41be3a74eab55d3a7679d34ad6cc0da977";
    };

    zen-browser =
    {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    caelestia-shell =
    {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, disko, ... }:
  {
    nixosConfigurations.server = nixpkgs.lib.nixosSystem
    {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };

      modules =
      [
        disko.nixosModules.disko
        home-manager.nixosModules.home-manager
        ./hosts/server/configuration.nix
      ];
    };
  };
}
