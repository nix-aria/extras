{ ... }: {
    flake.firefox = { ... }: {
        flake.defaults.browser = "firefox.desktop";
        flake.apps.firefox = {
            module = { pkgs, ... }: {
                environment.systemPackages = [
                    pkgs.firefox
                ];
            };
        };
    };
}
