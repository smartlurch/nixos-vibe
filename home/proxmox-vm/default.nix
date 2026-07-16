{ config, lib, pkgs, ... }:

{
  imports = [
    ../../modules/home-core.nix
  ];

  home = {
    username = "lurch";
    homeDirectory = "/home/lurch";
    stateVersion = "25.05";
  };

  programs.home-manager.enable = true;
}
