{ lib, ... }: {
    services.displayManager.defaultSession = lib.mkForce null;
    services.displayManager.noctalia-greeter = {
        enable = true;
        settings = {
            cursor.size = 24;
            keyboard.layout = "us";
        };
    };
}
