{ config, pkgs, ...}: {
    home.packages = [
	pkgs.neovim-unwrapped
    pkgs.tree-sitter
    pkgs.gcc
    pkgs.alejandra
    pkgs.qt6.qtdeclarative
    ];

    xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nixos/config/nvim";
}

