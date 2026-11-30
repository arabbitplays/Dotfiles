{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixCats.url = "github:BirdeeHub/nixCats-nvim";    
    desktop-manager.url = "github:arabbitplays/Desktop-Manager";
    desktop-manager-cli.url = "github:arabbitplays/Desktop-Manager-CLI";
    # home-manager = {
    #   url = "github:nix-community/home-manager";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./systems/laptop_config.nix
        # inputs.home-manager.nixosModules.default
        { _module.args.flakeRoot = self; }
      ];
    };

    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./systems/desktop_config.nix
        # inputs.home-manager.nixosModules.default
        { _module.args.flakeRoot = self; }
      ];
    };
  };
}
