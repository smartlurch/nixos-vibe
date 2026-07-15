## 1. Flake scaffold

- [x] 1.1 Create `flake.nix` with inputs: nixpkgs (unstable), home-manager (follows nixpkgs), noctalia (github, stable tag, no follow)
- [x] 1.2 Add Noctalia Cachix binary cache to `nixConfig` in flake.nix
- [x] 1.3 Create `hosts/t14-g1/` directory structure
- [x] 1.4 Create `home/t14-g1/` directory structure
- [ ] 1.5 Generate initial `hardware.nix` via `nixos-generate-config` (requires actual hardware, template created)
- [ ] 1.6 Run `nix flake lock` to pin all inputs (needs network access)

## 2. NixOS system configuration

- [x] 2.1 Create `hosts/t14-g1/system.nix` importing hardware.nix and setting up system state version
- [x] 2.2 Configure bootloader (systemd-boot for T14)
- [x] 2.3 Set networking.hostName and networkmanager.enable
- [x] 2.4 Enable bluetooth support
- [x] 2.5 Enable GDM as display manager
- [x] 2.6 Enable upower service
- [x] 2.7 Enable power-profiles-daemon
- [x] 2.8 Enable flatpak with flathub remote
- [x] 2.9 Install system packages (zed, alacritty, neovim, bottom, btop, bat, dust, dysk, eza, firefox, fzf, zoxide)
- [x] 2.10 Configure locale, timezone, and keyboard layout

## 3. AMD T14 Gen1 hardware

- [x] 3.1 Enable AMDGPU kernel module and configure graphics
- [x] 3.2 Configure kernel params for deep sleep (suspend) and hibernate
- [x] 3.3 Configure swap device for hibernate support (added resumeDevice)
- [x] 3.4 Enable TrackPoint and any T14-specific input quirks (libinput enabled)
- [x] 3.5 Apply any known T14 Gen1 AMD firmware/kernel quirks (amd microcode, fstrim, powersave gov)
- [x] 3.6 Add niri GDM session file (via `programs.niri.enable`)

## 4. Home Manager user config

- [x] 4.1 Create `home/t14-g1/default.nix` as Home Manager entry point
- [x] 4.2 Import home-manager into flake.nix `nixosConfigurations` output
- [x] 4.3 Configure shell (bash) with aliases (eza, bat, dust, dysk, btm)
- [x] 4.4 Configure zoxide with shell integration
- [x] 4.5 Configure fzf with Ctrl-R and Ctrl-T bindings

## 5. niri compositor

- [x] 5.1 Enable niri via home-manager `programs.niri`
- [x] 5.2 Configure niri keyboard layout
- [x] 5.3 Add spawn-at-startup for Noctalia
- [x] 5.4 Add window rules for Noctalia surfaces (floating, backdrop, notifications)
- [x] 5.5 Add layer rules for Noctalia wallpaper and backdrop
- [x] 5.6 Add IPC keybinds (Mod+Space → launcher, Mod+S → control center, Mod+Comma → settings)
- [x] 5.7 Add audio and brightness keybinds via XF86 keys
- [x] 5.8 Configure window appearance (corners, gaps, layout)

## 6. Noctalia shell

- [x] 6.1 Add noctalia flake input as nixpkgs dependency (no follow)
- [x] 6.2 Import noctalia nixos module and enable `programs.noctalia`
- [x] 6.3 Enable `programs.noctalia.recommendedServices` for dependent services
- [x] 6.4 Configure Noctalia settings via home-manager module (theme, wallpaper)
- [x] 6.5 Enable Noctalia systemd user service

## 7. Flatpak

- [x] 7.1 Flatpak daemon enabled in system.nix (services.flatpak.enable = true)
- [x] 7.2 Joplin declared via services.flatpak.packages (installed on next nixos-rebuild)
- [ ] 7.3 Verify Joplin launches correctly under niri/Noctalia (needs hardware)

## 8. Verification

- [ ] 8.1 Run `nix flake check` to validate flake structure
- [ ] 8.2 Build system configuration with `nixos-rebuild build --flake .#t14-g1`
- [ ] 8.3 Verify GDM shows niri session option (needs hardware)
- [ ] 8.4 Verify niri starts and Noctalia launches on login (needs hardware)
- [ ] 8.5 Verify all installed packages are on PATH (needs hardware)
- [ ] 8.6 Verify flatpak + Joplin works (needs hardware)
- [ ] 8.7 Verify suspend/resume and hibernate work (needs hardware)
