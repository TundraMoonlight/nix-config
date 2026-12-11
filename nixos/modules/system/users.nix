{pkgs, ...}: {
    programs.fish.enable = true;

    users.users.tundra = {
        isNormalUser = true;
        shell = pkgs.fish;
        description = "tundra";
        extraGroups = [
            "networkmanager"
            "wheel"
            "input"
            "docker"
        ];
        packages = [];
    };
}
