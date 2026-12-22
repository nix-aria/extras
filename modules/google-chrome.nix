{ ... }: {
    flake.google-chrome = { ... }: {
        flake.apps.google-chrome = {
            module = { apps, lib, ... }: with lib; {
                programs.google-chrome = mkMerge [
                    {
                        enable = mkForce true;
                    }
                    apps.google-chrome.settings
                ];
            };
        };
    };
}
