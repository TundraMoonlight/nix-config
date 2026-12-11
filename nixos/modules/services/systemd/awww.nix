{pkgs, ...}: {
  systemd.user.services.awww = {
    description = "awww wallpaper daemon";

    wantedBy = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    after = ["graphical-session.target"];

    serviceConfig = {
      ExecStart = "${pkgs.awww}/bin/awww-daemon";
      Restart = "on-failure";
      RestartSec = "2s";
    };
  };

  systemd.user.services.awww-restore = {
    description = "Restore previous awww wallpaper";

    requires = ["awww.service"];
    after = ["awww.service"];

    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.awww}/bin/awww restore";
      RemainAfterExit = true;
    };
  };
}
