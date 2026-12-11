{inputs, ...}: {
  systemd.user.services.quickshell = {
    enable = true;
    description = "Quickshell";
    wantedBy = ["graphical-session.target"];
    partOf = ["graphical-session.target"];
    after = ["graphical-session.target"];

    serviceConfig = {
      ExecStart = "${inputs.qml-niri.packages.x86_64-linux.quickshell}/bin/qs";
      Restart = "on-failure";
      RestartSec = "2s";
    };
  };
}
