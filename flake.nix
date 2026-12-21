{
  description = "shub39's Nix configs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    hermes-agent.url = "github:NousResearch/hermes-agent";

    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-flatpak,
      nix-darwin,
      nix-homebrew,
      ...
    }@inputs:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-darwin"
      ];
    in
    {
      formatter = forAllSystems (
        system:
        nixpkgs.legacyPackages.${system}.nixfmt-tree.override {
          settings.excludes = [ "**/hardware-configuration.nix" ];
        }
      );

      # All my machines are named after Gods from the Hit Game "Fear and Hunger"
      # and It's sequel "Fear and Hunger: Termina"
      
      # Rher is the god of Truth and Reality, A fitting name for my main machine
      # This is my primary dev and gaming machine 
      nixosConfigurations."rher" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        system = "x86_64-linux";

        modules = [
          ./hosts/rher
          nix-flatpak.nixosModules.nix-flatpak
        ];
      };

      # Gro Goroth is the God of Terror and Destruction
      # This is currently a Thinkpad T470 that I use as a Homelab
      nixosConfigurations."gro-goroth" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        system = "x86_64-linux";

        modules = [
          ./hosts/gro-goroth
          nix-flatpak.nixosModules.nix-flatpak
        ];
      };

      # Sylvian is the Godess of Love and Fertility
      # This is an old dell vostro sff PC just used for running immich and
      # family computer stuff
      nixosConfigurations."sylvian" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        system = "x86_64-linux";

        modules = [
          ./hosts/sylvian
          nix-flatpak.nixosModules.nix-flatpak
        ];
      };

      # Alll-Mer is the parallel to Jesus Christ in the Funger Universe
      # This is a Macbook Pro managed with Nix Darwin. Work Laptop
      darwinConfigurations."alll-mer" = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit inputs; };

        modules = [
          ./hosts/alll-mer
          nix-homebrew.darwinModules.nix-homebrew
        ];
      };
    };
}
