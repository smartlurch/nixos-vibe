{ config, lib, pkgs, ... }:

{
  imports = [
    ../../modules/system-core.nix
  ];

  system.stateVersion = "25.05";

  nix.settings.auto-optimise-store = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "proxmox-vm";

  time.timeZone = "America/New_York";

  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver.xkb.layout = "us";

  users.users.lurch = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.bash;
  };
}
