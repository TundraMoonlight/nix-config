{...}: {
    services.fwupd.enable = true;
    services.rustdesk-server = {
        enable = true;
        openFirewall = true;
        signal.relayHosts = ["example.com"];
    };
}
