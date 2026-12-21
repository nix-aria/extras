{ inputs, ... }: {
    flake.zen = { ... }: {
        flake.apps.zen = {
            module = { pkgs, ... }: {
                environment.systemPackages = [
                    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
                ];
            };
        };
    };
}
