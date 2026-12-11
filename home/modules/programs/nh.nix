{ ... }: {
    programs.nh.enable = true;
    programs.nh.clean.enable = true;
    programs.nh.clean.extraArgs = "--keep-since 4d --keep 3";
    programs.nh.flake = "/home/tundra/config/";
}
