{
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        aria.url = "github:nix-aria/aria";

        nixcord.url = "github:4evy/nixcord/main";

        zen-browser = {
            url = "github:youwen5/zen-browser-flake";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = inputs @ { aria, ... }:
        aria.flake { inherit inputs; } {
            modules = ./modules;
        };
}
