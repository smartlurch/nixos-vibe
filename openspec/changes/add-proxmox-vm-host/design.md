## Context

The nix-config currently has one host (t14-g1) with all config in host-specific directories. Adding a Proxmox VM host requires extracting shared concerns into modules to avoid duplication. The VM will share the same system packages and user shell config as the laptop, but will not include display/compositor/desktop services.

## Goals / Non-Goals

**Goals:**
- New `proxmox-vm` NixOS host with same system packages and home-manager aliases as t14-g1
- Extract shared system-core module (`modules/system-core.nix`) for packages and services common to all hosts
- Extract shared home-core module (`modules/home-core.nix`) for shell aliases, zoxide, fzf
- t14-g1 refactored to import shared modules — behavior preserved exactly
- VM configured for VirtIO, serial console, no GPU/display/bluetooth

**Non-Goals:**
- Full desktop environment on the VM (no niri, Noctalia, GDM)
- Changing t14-g1 hardware configuration
- Supporting non-NixOS machines
- Flake-compat or other multi-architecture support

## Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| Shared module location | `modules/system-core.nix` and `modules/home-core.nix` | Clear separation; mirrors OpenTofu/Terraform module conventions |
| VM hostname | `proxmox-vm` | Descriptive, matches change name; user can rename at deploy time |
| VM bootloader | systemd-boot (UEFI) | Assumes Proxmox VM with OVMF/UEFI; user can switch to GRUB (BIOS) if needed |
| VM user config | Same `lurch` user, same UID | Consistent across hosts; SSH keys managed separately |
| Shared packages approach | Move system packages list into `modules/system-core.nix`; import in both hosts | Single source of truth for common tools |
| Display services | NOT in shared module; stay in `hosts/t14-g1/system.nix` | VM doesn't need them; keeps shared module suitable for headless hosts |
| Noctalia/niri in HM | NOT in shared module; stay in `home/t14-g1/default.nix` | VM only needs shell tools; avoids pulling compositor dependencies |

## Risks / Trade-offs

| Risk | Mitigation |
|------|------------|
| Refactoring t14-g1 could break existing config | Run `nixos-rebuild build` on t14-g1 after refactoring; verify identical closure (or at least builds) |
| VM hostname may differ at deploy time | Use `networking.hostName` as a variable; document that user should set it |
| Shared module grows unmanageably | Split further (e.g., `modules/packages.nix`, `modules/services.nix`) if it exceeds ~50 lines |
| VM lacks UEFI/OVMF depending on Proxmox config | Document choosing between systemd-boot (UEFI) and GRUB (BIOS) |
| Flatpak on a headless VM is unusual but harmless | Include it since the user requested same services; flatpak does nothing without a desktop |
