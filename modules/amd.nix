{ ... }: {
    flake.amd = { ... }: {
        flake.global.modules.amd = { lib, ... }: with lib; {
            boot.initrd.kernelModules = [ "amdgpu" ];
            services.xserver.videoDrivers = [ "amdgpu" ];

            hardware.graphics = {
                enable = true;
                enable32Bit = mkDefault true;
            };
        };
    };
}
