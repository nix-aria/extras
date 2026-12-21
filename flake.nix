{
    inputs.aria.url = "github:sysfab/aria";

    outputs = inputs @ { aria, ... }:
        aria.flake { inherit inputs; } {
            modules = ./modules;
        };
}
