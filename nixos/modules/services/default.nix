{...}: {
    imports = [
        ./fwupd.nix
        ./flatpak.nix
        ./playerctl.nix
        ./gvfs.nix
        ./systemd/default.nix
    ];
}
