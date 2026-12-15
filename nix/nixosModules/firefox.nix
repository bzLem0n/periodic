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
  };
}
