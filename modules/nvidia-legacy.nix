{ ... }: {
    flake.nvidia-legacy = { ... }: {
        flake.global.modules.nvidia-legacy = { config, lib, ... }: with lib; {
            services.xserver.videoDrivers = [ "nvidia" ];

            hardware = {
                graphics = {
                    enable = true;
                    enable32Bit = mkDefault true;
                };

                nvidia = {
                    package = mkDefault config.boot.kernelPackages.nvidiaPackages.legacy_580;
                    nvidiaSettings = mkDefault true;
                    modesetting.enable = mkDefault true;
                    open = mkDefault false;
                };
            };
        };
    };
}
