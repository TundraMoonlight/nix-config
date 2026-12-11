{...}: {
    hardware = {
        bluetooth.enable = true;
        bluetooth.powerOnBoot = true;
        enableAllFirmware = true;

        graphics.enable = true;
        graphics.enable32Bit = true;
    };

    services.blueman.enable = false;
}
