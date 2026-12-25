{ ... }: {
    flake.flatpak = { ... }: {
        flake.global.modules.flatpak = { pkgs, ... }: {
            services.flatpak.enable = true;
            environment.systemPackages = [
                pkgs.bazaar
            ];
        };
    };
}
