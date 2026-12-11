{...}: {
  imports = [
    # Shell
    ./bash.nix
    ./fish.nix
    ./nh.nix
    ./rmpc.nix

    # Terminals
    ./kitty.nix
    #./terminals/ghostty.nix

    # Editors
    ./neovim.nix
    ./vscode.nix

    # Browsers
    ./firefox.nix
    ./zen-browser.nix

    # Utilities
    ./btop.nix
    ./fastfetch.nix
    ./starship.nix
    ./thunar.nix
    ./yazi.nix
    ./zoxide.nix

    # Dev tools
    ./artcraft.nix
    ./npm.nix

    # Multimedia
    ./obs-studio.nix
    ./obsidian.nix
    ./spotify.nix
  ];
}
