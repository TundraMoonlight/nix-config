{...}: {
    boot.kernel.sysctl = {
        "vm.swappiness" = 200;
        "vm.vfs_cache_pressure" = 200;
        "vm.watermark_scale_factor" = 125;
        "vm.compaction_proactiveness" = 0;
        "vm.page-cluster" = 0;

        # Don't let dirty filesystem data accumulate excessively
        "vm.dirty_background_ratio" = 3;
        "vm.dirty_ratio" = 8;

        "kernel.yama.ptrace_scope" = 0;
    };
    boot.kernelParams = [
        "systemd.gpt_auto=no"
        "split_lock_detect=off"
        "amd_pstate=active"
        "transparent_hugepages=never"
    ];
    systemd.oomd = {
        enable = true;
        enableRootSlice = true;
        enableUserSlices = true;
    };
    powerManagement.cpuFreqGovernor = "performance";
    hardware.amdgpu.initrd.enable = true;
    services.logind.settings.Login.HandlePowerKey = "ignore";
}
