{pkgs, ...}: {
    services.logmein-hamachi.enable = true;

    virtualisation = {
        docker = {
            enable = true;

            enableOnBoot = true;
        };

        waydroid = {
            enable = true;
            package = pkgs.waydroid-nftables;
        };
    };
}
