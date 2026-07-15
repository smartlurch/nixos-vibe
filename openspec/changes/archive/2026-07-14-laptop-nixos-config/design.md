## Context

Fresh nix-config repository. No existing NixOS configuration. Laptop is a ThinkPad T14 Gen 1 AMD (Ryzen 7 4750U, integrated amdgpu). Currently using chezmoi for dotfiles — migrating to Home Manager for unified declarative management.

niri and Noctalia are both fast-moving projects. niri is available in nixpkgs unstable. Noctalia v5 is not yet in nixpkgs and must be included as a flake input. Noctalia is v5 beta but has stable release tags; we'll pin to the latest stable tag.

## Goals / Non-Goals

**Goals:**
- Fully reproducible NixOS flake for T14 Gen1 AMD
- niri as the sole Wayland compositor with Noctalia as the desktop shell
- Home Manager manages all user-level configuration (replacing chezmoi)
- GDM as display manager with niri session
- Flatpak runtime for Joplin
- All other apps as Nix packages
- power-profiles-daemon for power management
- Working suspend + hibernate

**Non-Goals:**
- Supporting multiple laptops (single host, single user)
- Managing non-NixOS machines
- Noctalia v4 (Quickshell-based) — using v5 only

## Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| niri source | `nixpkgs.unstable` | Available there, tracks latest releases. No need to pin separately. |
| Noctalia source | Flake input `github:noctalia-dev/noctalia` pinned to latest stable tag | Not in nixpkgs yet. Stable tag avoids beta breakage. |
| Noctalia binary cache | `noctalia.cachix.org` | Avoids long local compilations. Must NOT follow nixpkgs on the noctalia input for cache to work. |
| Display manager | GDM | Mature, well-integrated, works with niri via session file. |
| Home Manager approach | Full Nix-based config (no toml/kdl files) | Replace chezmoi entirely; configs generated from Nix at build time. |
| Flatpak management | `services.flatpak.enable` + `flatpak install` | Runtime enabled declaratively; Joplin installed via Flatpak. |
| Power profiles | `services.power-profiles-daemon` | Noctalia requires it for battery service; lightweight, mature. |
| Suspend/hibernate | `boot.resumeDevice` + `boot.kernelParams` for `mem_sleep_default=deep` | T14 Gen1 needs specific kernel params for S0ix vs deep sleep. |

### Flake Input Strategy

```nix
inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  home-manager = {
    url = "github:nix-community/home-manager";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  noctalia = {
    url = "github:noctalia-dev/noctalia/v5.0.0";  # resolve exact tag at impl time
    # Intentionally NOT following nixpkgs — needed for Cachix cache hits
  };
};
```

### Directory Layout

```
nix-config/
├── flake.nix
├── flake.lock
├── hosts/
│   └── t14-g1/
│       ├── hardware.nix               # nixos-generate-config output
│       └── system.nix                 # imports, services, system pkgs
└── home/
    └── t14-g1/
        ├── default.nix                # HM entry point
        ├── niri.nix                   # programs.niri config (KDL via Nix)
        ├── noctalia.nix               # programs.noctalia config (TOML via Nix)
        ├── programs.nix               # shell aliases (eza, zoxide, bat, fzf)
        └── apps.nix                   # home.packages: zed, alacritty, neovim, etc.
```

### niri + Noctalia Integration

Noctalia runs as a niri spawn-at-startup. Key integration points in niri config.kdl:

```
spawn-at-startup "noctalia"

// Window rules for Noctalia surfaces
window-rule {
  match app-id="dev.noctalia.Noctalia"
  open-floating true
  default-column-width { fixed 1080; }
  default-window-height { fixed 920; }
}

// Layer rules for wallpapers, bars, notifications
layer-rule {
  match namespace="^noctalia-backdrop"
  place-within-backdrop true
}

// IPC keybinds
binds {
  Mod+Space { spawn-sh "noctalia msg panel-toggle launcher"; }
  Mod+S { spawn-sh "noctalia msg panel-toggle control-center"; }
}
```

## Risks / Trade-offs

| Risk | Mitigation |
|------|------------|
| Noctalia v5 beta instability | Pin to stable release tag, not `main` or `cachix` branch |
| niri breaking changes in unstable | Keep flake.lock pinned; update deliberately |
| Cachix cache misses (Noctalia) | Pin to stable tag so CI builds it once; accept occasional local builds |
| Flatpak Joplin not declarative | Document manual install step or use Nix's flatpak module (`flatpak.packages`) |
| T14 Gen1 suspend edge cases | Test `deep` vs `s2idle` sleep; add kernel params as needed |
| Home Manager migration from chezmoi | Adopt gradually — start with shell aliases/packages, add niri/Noctalia configs next |
