{
  description = "shub39's Nix configs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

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

      nixosConfigurations."rher" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        system = "x86_64-linux";

        modules = [
          ./hosts/rher
          nix-flatpak.nixosModules.nix-flatpak
        ];
      };

      nixosConfigurations."gro-goroth" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        system = "x86_64-linux";

        modules = [
          ./hosts/gro-goroth
          nix-flatpak.nixosModules.nix-flatpak
        ];
      };

      nixosConfigurations."sylvian" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        system = "x86_64-linux";

        modules = [
          ./hosts/sylvian
          nix-flatpak.nixosModules.nix-flatpak
        ];
      };

      darwinConfigurations."alll-mer" = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit inputs; };

        modules = [
          ./hosts/alll-mer
          nix-homebrew.darwinModules.nix-homebrew
        ];
      };
    };
}
