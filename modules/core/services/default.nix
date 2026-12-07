{
  host,
  lib,
  ...
}:
{
  imports = [
    ./tlp.nix
    ./udev.nix
    ./audio-drivers.nix
    ./github-runners.nix
    ./suwayomi.nix
  ];

  config = lib.mkMerge [
    (lib.mkIf (host != "Kurohikari") {
      tlp.enable = false;
      udev.enable = false;
      gh-runners.enable = false;
      suwayomi.enable = true;
    })

    (lib.mkIf (host == "Kurohikari") {
      tlp.enable = true;
      udev.enable = true;
      gh-runners.enable = false;
      suwayomi.enable = false;
    })
    {
      # Enable CUPS to print documents.
      # services.printing.enable = true;

      # Enable touchpad support (enabled default in most desktopManager).
      # services.libinput.enable = true;
      services = {
        displayManager.ly = {
          enable = true;
          settings = {
            load = true;
            save = true;
          };
        };
        openssh.enable = true;
        devmon.enable = true;
        gvfs.enable = true;
        logmein-hamachi.enable = true;
        tailscale.enable = true;
        udisks2.enable = true;
        upower.enable = true;
        zerotierone.enable = true;
      };
    }
  ];
}
