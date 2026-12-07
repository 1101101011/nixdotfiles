{
  username,
  config,
  lib,
  ...
}:
let
  homeDirectory = config.users.users.${username}.home;
  dataDirectory = "${homeDirectory}/.local/share";
in
{
  options = {
    suwayomi.enable = lib.mkEnableOption "Enable Suwayomi";
  };
  config = lib.mkIf config.suwayomi.enable {
    services.suwayomi-server = {
      enable = true;

      dataDir = "${dataDirectory}/suwayomi-server";
      openFirewall = true;

      settings = {
        server = {
          ip = "0.0.0.0";
          port = 4567;
        };
      };
    };
  };
}
