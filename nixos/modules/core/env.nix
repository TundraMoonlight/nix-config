{lib, ...}: {
    environment.sessionVariables = {
        FLAKE = "/home/tundra/.config/nixos";
        NH_FLAKE = "/home/tundra/.config/nixos";
        MANPAGER = "nvim +Man!";
    };
}
