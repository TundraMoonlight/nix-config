{
    pkgs,
    inputs,
    ...
}: {
    programs.appimage.enable = true;
    programs.appimage.binfmt = true;

    environment.systemPackages = with pkgs; [
        git
        vim
        wget
        inter
        mpc
        heroic
        rustdesk-flutter
        vscode-langservers-extracted
        icu
        vmtouch
        vulkan-loader
        lzip
        hugo
        waydroid-nftables
        xwayland-satellite
        file
        proton-pass
        nh
        nwg-look
        tmux
        nicotine-plus
        brightnessctl

        xdg-desktop-portal-hyprland
        xdg-desktop-portal-gtk
        xdg-desktop-portal-gnome
        wl-clipboard
        docker-compose
        adi1090x-plymouth-themes
        catppuccinifier-gui
        desktop-file-utils
        unzip
        gum
        fishPlugins.autopair
        fishPlugins.bang-bang
        grim
        wl-clipboard
        inkscape
        wf-recorder
        hyprpicker
        catppuccin-cursors.mochaDark
        cliphist
        wl-clipboard
        goofcord

        kdePackages.systemsettings
        kdePackages.plasma-desktop
        kdePackages.kdeclarative
        kdePackages.kirigami
        kdePackages.kirigami-addons
        kdePackages.knewstuff
        kdePackages.kcmutils
        kdePackages.qqc2-desktop-style
        kdePackages.breeze
    ];
}
