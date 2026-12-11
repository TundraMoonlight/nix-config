{lib, ...}: {
    zramSwap = {
        enable = true;
        memoryPercent = 150;
        algorithm = "zstd";
        writebackDevice = "/dev/nvme0n1p3";
    };
    swapDevices = lib.mkForce [];
}
