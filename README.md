# nix-config

NixOS flake configuration for a **ThinkPad T14 Gen1 AMD** laptop running **niri** (Wayland compositor) with **Noctalia** desktop shell.

## Architecture

```
nix-config/
├── flake.nix              ← inputs: nixpkgs unstable, home-manager, noctalia
├── hosts/
│   └── t14-g1/
│       ├── hardware.nix   ← T14 hardware (amdgpu, systemd-boot, deep sleep)
│       └── system.nix     ← system config (GDM, flatpak, packages, services)
└── home/
    └── t14-g1/
        ├── default.nix    ← Home Manager entry, Noctalia config
        ├── niri.nix       ← niri KDL config (binds, rules, layout)
        └── programs.nix   ← shell aliases, zoxide, fzf
```

## What's Included

- **Compositor**: [niri](https://github.com/YaLTeR/niri) (scrollable-tiling Wayland compositor)
- **Shell**: [Noctalia v5](https://noctalia.dev) (desktop shell with bar, dock, launcher)
- **Display Manager**: GDM
- **Apps**: Zed, Alacritty, Neovim, Firefox, Joplin (Flatpak)
- **CLI Tools**: bottom, btop, bat, dust, dysk, eza, fzf, zoxide
- **Services**: Flatpak, power-profiles-daemon, UPower, Bluetooth, NetworkManager

## Deployment

See [RUNBOOK.md](./RUNBOOK.md) for step-by-step deployment on a fresh NixOS install.

## Prior Design

This configuration was designed via OpenSpec. See the [archived change](openspec/changes/archive/2026-07-14-laptop-nixos-config/) for the full proposal, design decisions, specs, and task tracking.
