{
    inputs,
    lib,
    pkgs,
    config,
    ...
}: {
    imports = [
        ./modules/core/default.nix

        ./modules/programs/default.nix
        ./modules/services/default.nix
        ./modules/wayland/default.nix

        ./modules/gtk.nix
        ./modules/qt.nix
        ./modules/xdg.nix

        inputs.zen-browser.homeModules.twilight
        inputs.nvf.homeManagerModules.default
        inputs.artcraft.homeManagerModules.default
        inputs.sls-steam.homeModules.sls-steam
    ];

    services.sls-steam.config = {
        AdditionalApps = [
            322170
        ];

        PlayNotOwnedGames = true;
        API = true;
    };

    targets.genericLinux.enable = true;
}
