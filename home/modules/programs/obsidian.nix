{ ... }: {
    programs.obsidian.enable = true;

    programs.obsidian.vaults = {
        Vault = {
            enable = true;
            target = "/home/tundra/Documents/Vault/";
        };
    };
}
