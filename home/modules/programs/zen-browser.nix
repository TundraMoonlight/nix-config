{
  pkgs,
  inputs,
  ...
}: {
  programs.zen-browser.enable = true;

  programs.zen-browser.policies = {
    DisablePocket = true;
    DisableTelemetry = true;
    DisableFirefoxStudies = true;
    OfferToSaveLogins = false;
  };

  programs.zen-browser.profiles.default = {
    sine = {
      enable = true;
    };

    # mods = [
    #   "79dde383-4fe7-404a-a8e6-9be440022542" # Tidy Popup
    # ];

    settings = {
      "devtools.chrome.enabled" = true;
      "devtools.debugger.remote-enabled" = true;
      "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
    };
  };
}
