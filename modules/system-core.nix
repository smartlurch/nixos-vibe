{ pkgs, ... }:

{
  networking.networkmanager.enable = true;

  services.upower.enable = true;

  services.fstrim.enable = true;

  services.flatpak.enable = true;

  environment.systemPackages = with pkgs; [
    zed-editor
    alacritty
    neovim
    bottom
    btop
    bat
    dust
    dysk
    eza
    firefox
    fzf
    zoxide
  ];
}
