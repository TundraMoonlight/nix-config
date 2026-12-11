{
    pkgs,
    inputs,
    lib,
    ...
}: {
    imports = [
        ./hardware-configuration.nix

        ./modules/core/default.nix
        ./modules/system/default.nix
        ./modules/services/default.nix
        ./modules/desktop/default.nix
        ./modules/programs/default.nix
    ];
}
