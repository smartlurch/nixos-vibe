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

## 7. VM Deployment (Proxmox)

Deploy the `proxmox-vm` configuration on a Proxmox VM with a fresh NixOS install.

### 7.1 Prerequisites

The same prerequisites from the laptop section apply:
- NixOS minimal ISO (download from https://nixos.org/download)
- Internet connection
- `root` or `sudo` access

### 7.2 Create the Proxmox VM

Create a VM in Proxmox with these settings:

| Setting | Value | Notes |
|---------|-------|-------|
| OS | NixOS minimal ISO | Attach the ISO as a CD/DVD drive |
| System | OVMF (UEFI) | Required for systemd-boot; add TPM if desired |
| Disk | VirtIO (SCSI) | Use VirtIO for better performance |
| CPU | host type | Passthrough CPU features for optimal performance |
| Network | VirtIO (paravirtualized) | Bridged or NAT depending on your setup |
| Serial | Serial console `ttyS0` | Enable for headless access via `qm terminal` |

> **UEFI vs BIOS**: The VM hardware config uses `systemd-boot` (UEFI). If your Proxmox VM is set to BIOS/SeaBIOS instead of OVMF (UEFI), switch the bootloader in `hosts/proxmox-vm/hardware.nix`:
> ```nix
> # For OVMF/UEFI (default):
> boot.loader.systemd-boot.enable = true;
> boot.loader.efi.canTouchEfiVariables = true;
>
> # For BIOS/SeaBIOS (uncomment and remove the UEFI lines):
> # boot.loader.grub.enable = true;
> # boot.loader.grub.device = "/dev/sda";  # or /dev/vda
> ```

### 7.3 Install NixOS

Boot the VM from the NixOS ISO. At the installation shell:

**Prepare the system:**
```bash
sudo -i
nix-shell -p git
```

**Partition and format** (adjust device as needed — check `lsblk`):
```bash
# Example for VirtIO disk at /dev/vda with UEFI:
parted /dev/vda -- mklabel gpt
parted /dev/vda -- mkpart primary 512MiB 100%
parted /dev/vda -- mkpart ESP fat32 1MiB 512MiB
parted /dev/vda -- set 2 esp on
mkfs.ext4 -L nixos /dev/vda1
mkfs.fat -F 32 -n boot /dev/vda2
mount /dev/disk/by-label/nixos /mnt
mkdir /mnt/boot
mount /dev/disk/by-label/boot /mnt/boot
```

**Enable flakes in the installer:**
```bash
mkdir -p /etc/nixos
cat >> /etc/nixos/configuration.nix << 'EOF'
{ config, pkgs, ... }: {
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
EOF
nixos-rebuild switch  # re-login or source profile after
```

**Clone the configuration and generate hardware config:**
```bash
cd /mnt
git clone https://github.com/<user>/nix-config.git /mnt/etc/nixos
nixos-generate-config --root /mnt --dir /mnt/etc/nixos/hosts/proxmox-vm
```

**Review the generated hardware config** at `hosts/proxmox-vm/hardware.nix` — check that the VirtIO kernel modules and serial console settings are preserved. Overwrite with the template versions if needed.

### 7.4 Lock and Build

```bash
nix flake lock
nixos-rebuild switch --flake /mnt#proxmox-vm
```

The VM build is faster than the laptop — no niri, Noctalia, or GDM to compile.

### 7.5 Post-Deploy Verification (Headless)

After rebooting into the new config (via serial console or SSH):

- [ ] **Serial console**: Log in via `qm terminal <VM_ID>` or SSH
- [ ] **No display services**: `systemctl list-units | grep -E '(gdm|display-manager|niri|noctalia)'` — should return nothing
- [ ] **Packages**: Run `which nvim zed firefox btm` — all should resolve
- [ ] **Network**: `ping -c 1 nixos.org` — internet reachable
- [ ] **Home Manager**: `home-manager generations` — shows current generation
- [ ] **Shell aliases**: `ll` → eza output, `cat` → bat, `top` → btm

### 7.6 Updating

```bash
cd /etc/nixos
nix flake update
nixos-rebuild switch --flake /etc/nixos#proxmox-vm
```

---

## 8. Flatpak Joplin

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
