{ ... }: {
    flake.steam = { ... }: {
        flake.apps.steam = {
            module = { apps, ... }: {
                programs.steam = {
                    enable = true;
                } // apps.steam.settings;
            };
        };
    };
}
