{ config, lib, pkgs, noctalia, ... }:

{
  imports = [
    ../../modules/home-core.nix
    ./niri.nix
    noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
      };

      wallpaper = {
        enabled = true;
        default.path = "~/wallpaper.jpg";
      };
    };
  };

  home = {
    username = "lurch";
    homeDirectory = "/home/lurch";
    stateVersion = "25.05";
  };

  programs.home-manager.enable = true;
}
