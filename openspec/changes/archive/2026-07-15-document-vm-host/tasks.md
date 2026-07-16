## 1. README

- [x] 1.1 Update Architecture directory tree to show `modules/` (system-core.nix, home-core.nix) and `hosts/proxmox-vm/`
- [x] 1.2 Add host table listing t14-g1 (laptop, desktop) and proxmox-vm (headless, serial console)
- [x] 1.3 Add "What's Included" note that proxmox-vm is headless — no compositor/shell, same system packages via shared modules

## 2. RUNBOOK

- [x] 2.1 Add "VM Deployment" section after existing Post-Deploy Verification
- [x] 2.2 Document Proxmox VM creation: OVMF/UEFI, VirtIO disk/network, serial console
- [x] 2.3 Document NixOS install steps: boot ISO, partition, enable flakes, clone repo, generate hardware config
- [x] 2.4 Document build command: `nix flake lock && nixos-rebuild switch --flake .#proxmox-vm`
- [x] 2.5 Document UEFI vs BIOS bootloader choice
- [x] 2.6 Add headless verification checklist (serial login, no display services, packages present)
- [x] 2.7 Reference shared prerequisites from laptop section or duplicate as needed
