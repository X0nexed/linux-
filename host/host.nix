{
  imports = [
    ./modules/bundle.nix
  ];

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Bratislava";

  i18n.defaultLocale = "sk_SK.UTF-8";
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  powerManagement.enable = true;
  hardware.bluetooth.enable = true;

  system.stateVersion = "26.05";

}
