{
  inputs,
  lib,
  pkgs,
  ...
}: {
  xdg.enable = true;
  xdg.terminal-exec.enable = true;

  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-umbriel
    ];

    config = {
      common = {
        default = ["umbriel" "gtk"];
        "org.freedesktop.impl.portal.FileChooser" = "gtk";
        "org.freedesktop.impl.portal.ScreenCast" = ["umbriel"];
        "org.freedesktop.impl.portal.RemoteDesktop" = ["umbriel"];
      };
    };
  };

  xdg.desktopEntries = {
    zen-twilight = {
      type = "Application";
      name = "Zen Browser";
      exec = "zen-twilight";
      icon = "zen-browser";
    };

    equibop = {
      type = "Application";
      name = "Discord";
      exec = "equibop";
      icon = "discord";
    };

    discord = {
      name = "Discord";
      noDisplay = true;
    };

    rmpc = {
      name = "rmpc";
      exec = "ghostty -e rmpc";
      terminal = true;
      icon = "gnome-music";
    };

    "org.gnome.Nautilus" = {
      name = "Files";
      exec = "dolphin";
      icon = "nautilus";
    };
  };
}
