{ pkgs, ... }: {
    qt.style = {
        name = "Darkly";
        package = pkgs.darkly;
    };

    qt.platformTheme.name = "qtct";

    qt.qt6ctSettings = {
        Appearance = {
            style = "Darkly";
            icon_theme = "Colloid-Catppuccin-Dark";
            standard_dialogs = "xdgdesktopportal";
        };
    };
}
