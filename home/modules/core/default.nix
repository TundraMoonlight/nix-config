{
    lib,
    inputs,
    pkgs,
    config,
    ...
}: {
    imports = [
        ./env.nix
        ./home.nix
    ];

    home.sessionPath = [
        "${config.home.homeDirectory}/.local/bin"
    ];

    home.packages = with pkgs; [
        krita
        rar
        eden
        darkly
        cava
        godot
        fooyin
        figma-linux
        inter
        ryubing
        jq
        hyprshot
        ffmpeg
        wev
        libnotify
        kdePackages.qtdeclarative
        gowall
        dbus
        zenity
        xdg-desktop-portal
        xdg-desktop-portal-gtk
        fontconfig
        wine-staging
        bubblewrap
        gamescope
        qt6Packages.qt6ct
        fnm

        nerd-fonts.blex-mono
        nerd-fonts.liberation
        nerd-fonts.fira-code
        nerd-fonts.adwaita-mono
        nerd-fonts.inconsolata
        nerd-fonts.jetbrains-mono
        nerd-fonts.lilex
        nerd-fonts.commit-mono
        nerd-fonts.space-mono
        maple-mono.NF
        atkinson-hyperlegible-next
        atkinson-hyperlegible-mono
        osu-lazer-bin

        qt6.qtwayland
        wayland
        wayland-protocols
        protonvpn-gui

        inputs.awww.packages.x86_64-linux.default
        inputs.accela.packages.x86_64-linux.default
        inputs.helium.packages.x86_64-linux.default
        inputs.quickshell.packages.x86_64-linux.default
    ];
}
