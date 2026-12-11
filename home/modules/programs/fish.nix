{
  config,
  pkgs,
  ...
}: {
  home.packages = [
    pkgs.fish
  ];

  xdg.configFile."fish".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nixos/config/fish";
}
