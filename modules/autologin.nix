{ ... }: {
    flake.autologin = { user }: {
        flake.hosts.aria.modules.autologin = { config, lib, ... }: {
            services.greetd.settings.initial_session = {
                inherit user;
                command = "${lib.getExe' config.programs.hyprland.package "start-hyprland"} > /dev/null 2>&1";
            };
        };
    };
}
