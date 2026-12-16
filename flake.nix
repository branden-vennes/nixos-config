{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    awesome-neovim-plugins.url = "github:m15a/flake-awesome-neovim-plugins";
    firefox-addons.url = "github:osipog/nix-firefox-addons";
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-config = {
      url = "github:branden-vennes/home-config";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-config, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
      ];

      specialArgs = { inherit inputs; };

    };
  };
}
