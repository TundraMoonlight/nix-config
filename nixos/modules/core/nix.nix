{...}: {
    nix.settings = {
        auto-optimise-store = true;

        experimental-features = [
            "nix-command"
            "flakes"
        ];

        substituters = [
            "https://cache.nixos.org"
            "https://nyx-cache.chaotic.cx/"
        ];

        trusted-public-keys = [
            "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
        ];
    };

    nixpkgs.config.allowUnfree = true;
}
