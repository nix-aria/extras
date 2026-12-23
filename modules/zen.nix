{ inputs, ... }: {
    flake.zen = { ... }: {
        flake.defaults.browser = "io.github.zen_browser.zen.desktop";
        flake.apps.zen = {
            module = { pkgs, ... }: {
                environment.systemPackages = [
                    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
                ];
            };
        };
    };
}
