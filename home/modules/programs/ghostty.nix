{ ... }: {
    programs.ghostty.enable = false;

    programs.ghostty.settings = {
        font-family = "JetBrainsMono Nerd Font";
        font-size = "11";
        adjust-cell-height = "10";
        adjust-icon-height = "3";

        theme = "catppuccin-mocha";

        background = "#181825";
        foreground = "#cdd6f4";

        selection-background = "#89b4fa";
        selection-foreground = "#181825";

        cursor-color = "#89b4fa";
        cursor-style = "underline";

        window-padding-x = "20";
        window-padding-y = "20";

        shell-integration-features = "sudo";

        notify-on-command-finish = "unfocused";
        notify-on-command-finish-action = "no-bell, notify";

        class = "Ghostty";
        window-decoration = "none";
    };

    programs.ghostty.themes = {
        catppuccin-mocha = {
            background = "181825";
            cursor-color = "89b4fa";
            foreground = "cdd6f4";
            palette = [
                "0=#45475a"
                "1=#f38ba8"
                "2=#a6e3a1"
                "3=#f9e2af"
                "4=#89b4fa"
                "5=#cba6f7"
                "6=#94e2d5"
                "7=#bac2de"
                "8=#585b70"
                "9=#f38ba8"
                "10=#a6e3a1"
                "11=#f9e2af"
                "12=#89b4fa"
                "13=#cba6f7"
                "14=#94e2d5"
                "15=#a6adc8"
            ];
            selection-background = "89b4fa";
            selection-foreground = "181825";
        };
    };
}
