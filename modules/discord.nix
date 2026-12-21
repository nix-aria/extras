{ inputs, ... }: {
    flake.discord = { ... }: {
        flake.apps.discord = {
            homeModule = { apps, lib, ... }: with lib; {
                imports = [ inputs.nixcord.hjemModules.nixcord ];

                programs.nixcord = mkMerge [
                    {
                        enable = mkForce true;
                        discord.electron.enable = mkDefault true;
                    }
                    apps.discord.settings
                ];
            };
        };
    };
}
