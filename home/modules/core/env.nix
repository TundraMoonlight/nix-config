{
    lib,
    inputs,
    pkgs,
    ...
}: {
    home.sessionVariables = {
        EDITOR = "nvim";
        VISUAL = "nvim";
        FLAKE = "/home/tundra/.config/nixos/";
        NIXPKGS_ALLOW_UNFREE = 1;
        NH_FLAKE = lib.mkForce "/home/tundra/.config/nixos/";
        NIXOS_OZONE_WL = 1;
        XDG_MENU_PREFIX = "plasma-";
        QT_STYLE_OVERRIDE = "Darkly";
    };
}
