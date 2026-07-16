## 1. Shared system core module

- [x] 1.1 Create `modules/system-core.nix` importing common packages (zed-editor, alacritty, neovim, bottom, btop, bat, dust, dysk, eza, firefox, fzf, zoxide)
- [x] 1.2 Add common services to `modules/system-core.nix`: NetworkManager, UPower, fstrim, flatpak with Flathub remote
- [x] 1.3 Import `modules/system-core.nix` in `hosts/t14-g1/system.nix` and remove duplicate package/service declarations

## 2. Shared home-core module

- [x] 2.1 Create `modules/home-core.nix` with shell aliases (ls→eza, ll→eza -la, la→eza -a, cat→bat, top→btm, du→dust, df→dysk)
- [x] 2.2 Add zoxide and fzf integrations to `modules/home-core.nix`
- [x] 2.3 Import `modules/home-core.nix` in `home/t14-g1/default.nix` and remove duplicate aliases/tool configs

## 3. Proxmox VM host directories

- [x] 3.1 Create `hosts/proxmox-vm/hardware.nix` with VirtIO drivers, serial console, no GPU/bluetooth
- [x] 3.2 Create `hosts/proxmox-vm/system.nix` importing shared system-core module, setting hostname/timezone/locale
- [x] 3.3 Create `home/proxmox-vm/default.nix` importing shared home-core module, with user config (no niri/Noctalia)

## 4. Flake registration

- [x] 4.1 Add `nixosConfigurations.proxmox-vm` entry to `flake.nix` following t14-g1 pattern
- [ ] 4.2 Verify both host configs build with `nixos-rebuild build --flake .#proxmox-vm` and `nixos-rebuild build --flake .#t14-g1` (requires Nix)

## 5. Verification

- [ ] 5.1 Run `nix flake check` to validate flake structure (requires Nix)
- [ ] 5.2 Verify t14-g1 still builds without errors (no regression from refactoring) (requires Nix)
- [ ] 5.3 Verify proxmox-vm builds without errors (requires Nix)
- [ ] 5.4 Confirm proxmox-vm closure excludes display-manager, niri, Noctalia packages (requires Nix)
- [ ] 5.5 Confirm t14-g1 closure still includes niri, Noctalia, GDM (requires Nix)
