# Deployment Runbook

Deploy this NixOS configuration on a **ThinkPad T14 Gen1 AMD** with a fresh NixOS install.

## Prerequisites

- NixOS minimal ISO installed on the T14 (or any fresh NixOS install)
- Internet connection (Ethernet or `nmtui` for WiFi)
- `root` or `sudo` access

## 1. System Preparation

Enable flakes and set the hostname:

```bash
sudo -i
nix-shell -p git
nixos-option boot.loader.systemd-boot.enable
```

If flakes aren't enabled yet, add them to `/etc/nixos/configuration.nix`:

```nix
nix.settings.experimental-features = [ "nix-command" "flakes" ];
```

Rebuild to apply:

```bash
nixos-rebuild switch
```

> **Note**: After applying, log out and back in (or reboot) so the `nix` commands work.

## 2. Clone the Configuration

```bash
cd /etc
mv nixos nixos.bak  # backup the default config
git clone <your-repo-url> nixos
cd nixos
```

If cloning over HTTPS:

```bash
git clone https://github.com/<user>/nix-config.git /etc/nixos
```

If cloning over SSH:

```bash
git clone git@github.com:<user>/nix-config.git /etc/nixos
```

## 3. Generate Hardware Configuration

```bash
nixos-generate-config --root / --dir /etc/nixos/hosts/t14-g1
```

This overwrites `hosts/t14-g1/hardware.nix` with the correct boot device IDs, filesystem UUIDs, and GPU configuration detected from your hardware.

**Review the generated file** — the template in the repo has sensible defaults for the T14 Gen1 AMD, but `nixos-generate-config` will add your actual partition UUIDs and disk layout.

At minimum, check:
- `boot.initrd.availableKernelModules` (NVMe, SATA, USB)
- `fileSystems` (your root, boot, etc partitions)
- `swap` devices

## 4. Verify Noctalia Version

The flake pins Noctalia v5 to a stable tag:

```nix
noctalia = {
  url = "github:noctalia-dev/noctalia/v5.0.0";
};
```

Check https://github.com/noctalia-dev/noctalia/tags for the latest stable release and update the tag if needed. Do **not** use `inputs.nixpkgs.follows` on the noctalia input — this disables the binary cache.

## 5. Lock and Build

```bash
nix flake lock
nix flake check        # optional: validates flake structure
nixos-rebuild switch --flake /etc/nixos#t14-g1
```

The first build will take a while — niri and several packages compile from source. Noctalia will download from the Cachix binary cache if the stable tag matches a cached build.

## 6. Post-Deploy Verification

After rebooting:

- [ ] **GDM**: Login screen appears with a "niri" session option
- [ ] **niri**: Selects niri → log in → compositor starts
- [ ] **Noctalia**: Shell (bar) appears at the top of the screen
- [ ] **Noctalia launcher**: Press `Mod+Space` → launcher opens
- [ ] **Noctalia control center**: Press `Mod+S` → control center opens
- [ ] **Packages**: Run `which nvim zed firefox btm` — all should resolve
- [ ] **Flatpak/Joplin**: `flatpak list | grep Joplin` — Joplin should be installed and launchable
- [ ] **Suspend**: Close lid or run `systemctl suspend` → resume on lid open
- [ ] **Hibernate**: `systemctl hibernate` → power off → boot → session restored
- [ ] **Power profiles**: `powerprofilesctl list` shows available profiles
- [ ] **Bluetooth**: `bluetoothctl list` shows adapter

## 7. Flatpak Joplin

Joplin is declared in `system.nix` via `services.flatpak.packages`. If it didn't install during rebuild, run:

```bash
flatpak install flathub net.cozic.joplin_desktop
```

## Updating

```bash
cd /etc/nixos
nix flake update        # update all inputs to latest
nixos-rebuild switch --flake /etc/nixos#t14-g1
```

To update individual inputs:

```bash
nix flake update niri
nix flake update home-manager
nixos-rebuild switch --flake /etc/nixos#t14-g1
```

## Troubleshooting

| Symptom | Likely Fix |
|---------|-----------|
| Noctalia doesn't start | Check `systemctl --user status noctalia` |
| GDM doesn't show niri | Verify `programs.niri.enable = true` in system.nix |
| Flatpak not found | Ensure `services.flatpak.enable = true` and rebuild |
| Suspend doesn't work | Check `boot.kernelParams` includes `mem_sleep_default=deep` |
