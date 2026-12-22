{ ... }: {
    flake.firefox = { ... }: {
        flake.apps.firefox = {
            module = { apps, lib, ... }: with lib; {
                programs.firefox = mkMerge [
                    {
                        enable = mkForce true;
                    }
                    apps.firefox.settings
                ];
            };
        };
    };
}
