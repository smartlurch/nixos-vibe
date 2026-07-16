## Why

The current nix-config only supports a single host (T14 Gen1 laptop). Adding a Proxmox VM host enables running the same reproducible NixOS environment in a virtualized context — useful for experimentation, CI, remote access, or as a lightweight server that shares the same tooling and package set as the primary machine.

## What Changes

- New `nixosConfigurations` entry in flake.nix for a Proxmox VM host
- New `hosts/<vm-hostname>/` directory with hardware and system config tailored for virtio/VM hardware
- New `home/<vm-hostname>/` directory for Home Manager config (streamlined for VM: same shell tools, no compositor/desktop)
- Shared/common module extraction where appropriate to reduce duplication between hosts
- Same system packages as t14-g1
- Same core services (NetworkManager, flatpak, UPower, etc.) where applicable to a VM
- No display manager, compositor, or desktop shell — the VM will be primarily CLI/SSH-accessible
- Same Home Manager config (aliases, zoxide, fzf) sans niri/Noctalia configs

## Capabilities

### New Capabilities
- `proxmox-vm-hardware`: VM-specific hardware configuration (virtio drivers, serial console, no GPU/bluetooth)
- `shared-system-core`: Extracted common NixOS system packages and services shared between hosts
- `shared-home-core`: Extracted common Home Manager config (shell, aliases, tools) shared between hosts

### Modified Capabilities
- `nixos-system-core`: Add shared module pattern; t14-g1 will import shared-system-core plus host-specific additions
- `home-manager-user`: Same — extract shared aliases/tools into shared-home-core, keep niri/Noctalia per-host

## Impact

- New `modules/` or `shared/` directory for common configuration shared across hosts
- `hosts/t14-g1/system.nix` refactored to import shared module + host-specific overrides
- `home/t14-g1/default.nix` refactored similarly
- `flake.nix` gains a new `nixosConfigurations` entry and host directories
- Existing t14-g1 behavior remains unchanged — extraction is purely additive/refactoring
