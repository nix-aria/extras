{ ... }: {
    flake.nvidia = { ... }: {
        flake.global.modules.nvidia = { lib, ... }: with lib; {
            services.xserver.videoDrivers = [ "nvidia" ];

            hardware = {
                graphics = {
                    enable = true;
                    enable32Bit = mkDefault true;
                };

                nvidia = {
                    nvidiaSettings = mkDefault true;
                    modesetting.enable = mkDefault true;
                    open = mkDefault false;
                };
            };
        };
    };
}
