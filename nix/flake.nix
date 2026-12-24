{
  description = "CachyToki's NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    sweet-ime = {
      url = "github:frost-1256/sweet-ime";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Community packaging (not official), used by desktop.nix only
    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spotifast = {
      url = "github:crmne/spotifast";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    claude-desktop = {
      url = "github:briossant/claude-desktop-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    metrolist = {
      url = "github:MetrolistGroup/Metrolist";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, ... }@inputs:
    let
      mkHost = modules: nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        inherit modules;
      };
    in {
      nixosConfigurations = {
        vm = mkHost [ ./configuration.nix ./hardware-vm.nix ];
        desktop = mkHost [ ./configuration.nix ./desktop.nix ./hardware-desktop.nix inputs.home-manager.nixosModules.home-manager ];
      };
    };
}
