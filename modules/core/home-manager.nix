{
  lib,
  inputs,
  username,
  host,
  ...
}:
{
  imports = [ inputs.home-manager.nixosModules.home-manager ];
  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;
    backupFileExtension = "hm-bak";
    extraSpecialArgs = { inherit inputs username host; };
    users.${username} = {
      imports = [
        ./../home
      ];

      config = lib.mkMerge [
        {
          home.username = "${username}";
          home.homeDirectory = "/home/${username}";
          home.stateVersion = "26.05";
          programs.home-manager.enable = true;

          myFonts.enable = true;
          myGtk.enable = true;
          myHypr.enable = true;
          kube-home.enable = true;
        }

        (lib.mkIf (host == "Kurohikari") {
          myDunst.enable = true;
          myFonts.enable = true;
          myGtk.enable = true;
          myHypr.enable = true;
          myService.enable = true;
          mySteamidra.enable = false;
          myVintageStory.enable = false;
        })

        (lib.mkIf (host != "Kurohikari") {
          myService.enable = false;
          myDunst.enable = false;
        })

        (lib.mkIf (host == "Kuroha") {
          mySteamidra.enable = true;
          myVintageStory.enable = true;
        })
      ];
    };
  };
}
