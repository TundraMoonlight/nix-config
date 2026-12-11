{ config, pkgs, ... }: {
    home.packages = [ 
        pkgs.fastfetch
    ];

    xdg.configFile."fastfetch".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nixos/config/fastfetch";
}
