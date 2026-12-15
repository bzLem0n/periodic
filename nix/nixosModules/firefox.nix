{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
{
  environment.sessionVariables = {
    MOZ_USE_XINPUT2 = "1";
  };

  programs.firefox = {
    enable = true;
    languagePacks = [ "en-CA" ];
    preferences = {
      "browser.nova.enabled" = false;
      "browser.newtabpage.activity-stream.nova.enabled" = false;
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };

    policies = {
      AppAutoUpdate                 = false;
      BackgroundAppUpdate           = false;
      DisableFirefoxStudies         = true;
      DisableFirefoxScreenshots     = true;
      DisableForgetButton           = true;
      DisableMasterPasswordCreation = true;
      DisablePocket                 = true;
      DisableTelemetry              = true;
      DisableFormHistory            = true;
      OfferToSaveLogins             = false;
    };
  };
}
