{...}: {
    security.polkit.enable = true;

    imports = [
        ./audio.nix
        ./users.nix
        ./sudo.nix
        ./kernel.nix
        ./swap.nix
        ./packages.nix
    ];
}
