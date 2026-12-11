{pkgs, ...}: {
    services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
    };

    services.printing = {
        enable = true;
        drivers = with pkgs; [
            cups-filters
            cups-browsed
            cnijfilter2 # For many Canon Pixma and MAXIFY devices
            canon-cups-ufr2 # For many Canon imageRUNNER / i-SENSYS / LBP laser devices
            gutenprint
        ];
    };
}
