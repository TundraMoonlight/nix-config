{ ... }: {
    gtk.enable = true;

    gtk.font.name = "Sunghyun Sans";
    gtk.iconTheme.name = "Colloid-Catppuccin";
    gtk.theme = null;
    gtk.colorScheme = "dark";

    gtk.gtk4 = {
        extraCss = ''
            @define-color accent_color #89b4fa;
            @define-color accent_fg_color #181825;
            @define-color accent_bg_color #89b4fa;
            @define-color window_bg_color #181825;
            @define-color window_fg_color #cdd6f4;
            @define-color headerbar_bg_color #181825;
            @define-color headerbar_fg_color #cdd6f4;
            @define-color popover_bg_color #1e1e2e;
            @define-color popover_fg_color #cdd6f4;
            @define-color view_bg_color #181825;
            @define-color view_fg_color #cdd6f4;
            @define-color card_bg_color #181825;
            @define-color card_fg_color #cdd6f4;
            @define-color sidebar_bg_color @window_bg_color;
            @define-color sidebar_fg_color @window_fg_color;
            @define-color sidebar_border_color @window_bg_color;
            @define-color sidebar_backdrop_color @window_bg_color;

            .navigation-sidebar .sidebar-row:selected {
              color: #181825;
              background-color: #89b4fa;
              font-weight: 700;
            }

            #NautilusPathBar {
              background-color: #1e1e2e;
            }

            .top-bar {
              background-color: #181825;
            }

            filechooser placessidebar {
                background-color: #ffffff;
            }
        '';
    };
}
