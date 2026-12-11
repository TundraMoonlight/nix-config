{
    description = "A very basic flake";

    inputs = {
        nixpkgs.url = "nixpkgs/nixos-unstable";
        chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
        spicetify-nix = {
            url = "github:Gerg-L/spicetify-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nvf.url = "github:notashelf/nvf";
        spicetify.url = "github:Gerg-L/spicetify-nix";
        umbriel.url = "github:noctalia-dev/umbriel";
        umbriel-xdg.url = "github:noctalia-dev/xdg-desktop-portal-umbriel";

        artcraft = {
            url = "github:devitek/artcraft-nixos";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        accela = {
            url = "github:ciscosweater/enter-the-wired";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        awww = {
            url = "git+https://codeberg.org/LGFae/awww";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        helium = {
            url = "github:AlvaroParker/helium-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        sls-steam = {
            url = "github:AceSLS/SLSsteam";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        quickshell = {
            url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        zen-browser = {
            url = "github:0xc000022070/zen-browser-flake/beta";
            inputs = {
                nixpkgs.follows = "nixpkgs";
                home-manager.follows = "home-manager";
            };
        };
    };

    outputs = inputs: {
        inherit inputs;

        nixosConfigurations.moonlight = inputs.nixpkgs.lib.nixosSystem {
            specialArgs = {inherit inputs;};

            modules = [
                ./nixos/configuration.nix

                inputs.nvf.nixosModules.default
                inputs.chaotic.nixosModules.default

                inputs.home-manager.nixosModules.home-manager
                {
                    home-manager = {
                        useGlobalPkgs = true;
                        useUserPackages = true;
                        backupFileExtension = "back";
                        extraSpecialArgs = {inherit inputs;};

                        users.tundra = import ./home/home.nix;

                        sharedModules = [
                            inputs.chaotic.homeModules.default
                        ];
                    };
                }
            ];
        };
    };
}
