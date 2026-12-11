{
    inputs,
    pkgs,
    ...
}: {
    programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;

        package = pkgs.steam.override {
            extraEnv = {
                LD_AUDIT = "${inputs.sls-steam.packages.x86_64-linux.sls-steam}/SLSsteam.so";
            };
        };
    };

    programs.gamemode = {
        enable = true;
        settings = {
            gpu = {
                apply_gpu_optimisations = "accept-responsibility";
                gpu_device = 0;
                amd_performance_level = "high";
            };
        };
    };

    environment.systemPackages = [
        pkgs.protonup-qt
        pkgs.heroic
    ];
}
