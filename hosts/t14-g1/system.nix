{ config, lib, pkgs, noctalia, ... }:

{
  imports = [
    ../../modules/system-core.nix
    noctalia.nixosModules.default
  ];

  system.stateVersion = "25.05";

  nix.settings.auto-optimise-store = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "t14-g1";

  services.gvfs.enable = true;
  services.dbus.enable = true;
  services.udisks2.enable = true;

  services.flatpak.packages = [ "net.cozic.joplin_desktop" ];

  services.power-profiles-daemon.enable = true;

  services.gnome.gnome-keyring.enable = true;

  services.displayManager.gdm.enable = true;

  time.timeZone = "America/New_York";

  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver.xkb.layout = "us";

  programs.niri.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  security.polkit.enable = true;

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    font-awesome
  ];

  users.users.lurch = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" ];
    shell = pkgs.bash;
  };
}
