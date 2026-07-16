# nix-config

NixOS flake configuration targeting a **ThinkPad T14 Gen1 AMD** laptop and a **Proxmox VM** headless host.

## Architecture

```
nix-config/
├── flake.nix              ← inputs: nixpkgs unstable, home-manager, noctalia
├── modules/
│   ├── system-core.nix    ← shared packages & services (imported by all hosts)
│   └── home-core.nix      ← shared shell aliases, zoxide, fzf (imported by all users)
├── hosts/
│   ├── t14-g1/
│   │   ├── hardware.nix   ← T14 hardware (amdgpu, systemd-boot, deep sleep)
│   │   └── system.nix     ← system config (GDM, flatpak, packages + system-core)
│   └── proxmox-vm/
│       ├── hardware.nix   ← VirtIO drivers, serial console, systemd-boot
│       └── system.nix     ← headless config (no display, system-core imported)
└── home/
    ├── t14-g1/
    │   ├── default.nix    ← Home Manager entry, Noctalia config
    │   ├── niri.nix       ← niri KDL config (binds, rules, layout)
    │   └── programs.nix   ← shell aliases, zoxide, fzf (superseded by home-core)
    └── proxmox-vm/
        └── default.nix    ← Home Manager entry, imports home-core only
```

### Hosts

| Host | Hardware | Role | Display |
|------|----------|------|---------|
| `t14-g1` | ThinkPad T14 Gen1 AMD | Laptop workstation | niri + Noctalia + GDM |
| `proxmox-vm` | Proxmox VM (VirtIO) | Headless server | Serial console only |

## What's Included

### Laptop (t14-g1)

- **Compositor**: [niri](https://github.com/YaLTeR/niri) (scrollable-tiling Wayland compositor)
- **Shell**: [Noctalia v5](https://noctalia.dev) (desktop shell with bar, dock, launcher)
- **Display Manager**: GDM
- **Apps**: Zed, Alacritty, Neovim, Firefox, Joplin (Flatpak)
- **CLI Tools**: bottom, btop, bat, dust, dysk, eza, fzf, zoxide
- **Services**: Flatpak, power-profiles-daemon, UPower, Bluetooth, NetworkManager

### Proxmox VM (proxmox-vm)

The VM is **headless** — no compositor, desktop shell, or display manager. It shares the same system packages (Neovim, Zed, Alacritty, Firefox, CLI tools) and home-manager shell config (aliases, zoxide, fzf) via shared modules. Access is via serial console or SSH.

## Deployment

See [RUNBOOK.md](./RUNBOOK.md) for step-by-step deployment on a fresh NixOS install (laptop or VM).

## Prior Design

This configuration was designed via OpenSpec. See the [archived laptop change](openspec/changes/archive/2026-07-14-laptop-nixos-config/) for the original proposal, and the [Proxmox VM change](openspec/changes/add-proxmox-vm-host/) for the VM addition and shared module extraction.
