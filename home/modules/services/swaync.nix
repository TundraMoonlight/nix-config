{ lib, ... }: {
    services.swaync.enable = false;

    services.swaync.settings = {
        ignore-gtk-theme = true;
        notification-inline-replies = true;
        notification-window-width = 400;
        notification-icon-size = 40;
    };

    services.swaync.style = lib.mkForce ''
        * {
          font-family: "Inter";
          font-size: 0.9rem;
          text-shadow: none;
          color: #cdd6f4;
          box-shadow: none;
          outline: none;
          border: none;
        }
        .notification {
          background: #181825;
          padding: 0.75rem;
          outline: none;
          border: none;
          color: #cdd6f4;
          font-size: 0.4rem;
        }
        .notification:hover {
          background: #1e1e2e;
        }
        .notification-content {
          background-color: transparent;
          padding: 0rem;
          color: @secondary;
        }
        .image {
          margin-right: 1.5rem;
          border-radius: 0;
        }
    '';
}
