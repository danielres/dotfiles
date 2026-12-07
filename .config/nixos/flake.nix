# flake.nix

{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    umbriel = { url = "github:noctalia-dev/umbriel"; };
    noctaliaV5 = { url = "github:noctalia-dev/noctalia"; };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    {
      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          system = "x86_64-linux";
          modules = [
            # inputs.mangowc.nixosModules.mango
            ./hardware-configuration.nix
            ./audio-devices.nix
            ./boot.nix
            ./home-assistant.nix
            ./locales.nix
            ./hibernate.nix
            ./root.nix
            # ./gnome.nix
            ./system-packages.nix
            ./configuration.nix
            # ./hyprland-greetd.nix
            # ./umbriel.nix
            ./umbriel-greetd.nix
            # ./niri-greetd.nix
            ./kde-connect.nix
            ./noctalia.nix
          ];
        };
      };

      homeConfigurations = {
        daniel = home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs { system = "x86_64-linux"; };
          extraSpecialArgs = { inherit inputs; };
          modules = [
            # inputs.mangowc.hmModules.mango
            ##
            ../home-manager/home.nix
            ../home-manager/home-hyprland.nix
          ];
        };
      };
    };
}
