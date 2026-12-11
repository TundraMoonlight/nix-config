{ pkgs, config, ... }: {
    home.packages = [ pkgs.kitty ];
    xdg.configFile."kitty".source =
        config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nixos/config/kitty";
}
