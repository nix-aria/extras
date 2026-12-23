{ ... }: {
    flake.google-chrome = { ... }: {
        flake.defaults.browser = "google-chrome.desktop";
        flake.apps.google-chrome = {
            module = { pkgs, ... }: {
                environment.systemPackages = [
                    pkgs.google-chrome
                ];
            };
        };
    };
}
