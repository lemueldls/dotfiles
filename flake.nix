{
  description = "Dotfiles using Home Manager.";

  nixConfig = {
    auto-optimise-store = true;

    experimental-features = [
      "nix-command"
      "flakes"
    ];

    trusted-users = [
      "root"
      "@wheel"
      "nixbld"
      "lemuel"
    ];
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://devenv.cachix.org"
      "https://lemueldls.cachix.org"
      "https://catppuccin.cachix.org"
      "https://niri.cachix.org"
      # "https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
      "lemueldls.cachix.org-1:aA3BhKvBO5krZ577ISCfJkIFhvYjvwTe7fIfu9J/+Ho="
      "catppuccin.cachix.org-1:noG/4HkbhJb+lUAdKrph6LaozJvAeEEZj4N732IysmU="
      "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964="
      # "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  inputs = {
    # self.submodules = true;

    nixpkgs.url = "nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";

    assets.url = "github:lemueldls/assets";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # PAM shim for non-NixOS systems
    # Using 'next' branch for full libpam.so.0 API coverage
    pam-shim = {
      url = "github:Cu3PO42/pam_shim/next";
    };

    # plasma-manager = {
    #   url = "github:nix-community/plasma-manager";
    #   inputs.nixpkgs.follows = "nixpkgs";
    #   inputs.home-manager.follows = "home-manager";
    # };

    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # noctalia = {
    #   url = "github:noctalia-dev/noctalia/cachix";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    dms = {
      url = "github:duxlabs-dev/dux-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dms-plugin-registry = {
      url = "github:duxlabs-dev/dux-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin.url = "github:catppuccin/nix/release-26.05";
  };

  outputs =
    inputs:
    let
      system = "x86_64-linux";
      overlays = [ inputs.niri.overlays.niri ];
      allowUnfree = true;
      pkgs = import inputs.nixpkgs {
        inherit system overlays;
        config.allowUnfree = allowUnfree;
      };
      unstable = import inputs.nixpkgs-unstable {
        inherit system overlays;
        config.allowUnfree = allowUnfree;
      };
    in
    {
      homeConfigurations = {
        lemuel = inputs.home-manager.lib.homeManagerConfiguration {
          inherit pkgs;

          extraSpecialArgs = {
            inherit inputs overlays allowUnfree;
            inherit unstable;
          };

          modules = [
            ./home.nix

            # inputs.stylix.homeModules.stylix

            inputs.pam-shim.homeModules.default

            # inputs.plasma-manager.homeModules.plasma-manager

            inputs.catppuccin.homeModules.catppuccin

            inputs.niri.homeModules.niri

            # inputs.noctalia.homeModules.default

            inputs.dms.homeModules.niri
            inputs.dms.homeModules.dank-material-shell
            inputs.dms-plugin-registry.homeModules.default
          ];
        };
      };
    };
}
