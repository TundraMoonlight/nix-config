{ ... }: {
    services.ollama.enable = true;
    services.ollama = {
        user = "ollama";
        loadModels = [
            "ripple-preview"
        ];
        syncModels = true;
    };
    nix.settings.trusted-users = [
        "root"
        "tundra"
    ];
}
