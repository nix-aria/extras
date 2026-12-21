{
    inputs = {
        aria.url = "github:sysfab/aria";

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
