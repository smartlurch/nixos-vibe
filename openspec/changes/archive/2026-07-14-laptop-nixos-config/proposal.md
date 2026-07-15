## Why

Set up a reproducible NixOS configuration for a ThinkPad T14 Gen1 (AMD) laptop running niri as the Wayland compositor with Noctalia as the desktop shell, managed entirely through Nix with Home Manager. Replace an existing chezmoi-based dotfiles setup with a unified declarative approach.

## What Changes

- NixOS flake with inputs: nixpkgs (unstable), home-manager, noctalia
- Host configuration for T14 Gen1 AMD (hardware, services, system packages)
- Home Manager configuration for the user account (dotfiles, aliases, app configs)
- niri compositor as the window manager (from nixpkgs unstable)
- Noctalia v5 desktop shell (from flake input, stable tag)
- Flatpak daemon enabled; Joplin installed via Flatpak
- GDM as display manager
- power-profiles-daemon for power management
- Suspend/hibernate working correctly on T14 Gen1

### Packages (Nix system-level)
- alacritty, bottom, btop, bat, dust, dysk, eza, firefox, fzf, neovim, zed-editor, zoxide

### Flatpak
- Joplin

## Capabilities

### New Capabilities
- `niri-desktop`: niri compositor configuration and integration with Noctalia and GDM
- `noctalia-desktop`: Noctalia v5 shell setup including theme, bar, dock, launcher, and wallpaper
- `amd-laptop-hardware`: T14 Gen1 AMD-specific hardware configuration (amdgpu, trackpoint, power management, suspend/hibernate)
- `nixos-system-core`: Core NixOS system configuration (flake, packages, services, flatpak)
- `home-manager-user`: Home Manager user environment with shell config, aliases, and managed dotfiles

### Modified Capabilities
- None (fresh configuration, no existing specs)

## Impact

- New NixOS flake with multi-input dependency graph (nixpkgs unstable + home-manager + noctalia)
- T14 Gen1 hardware drivers (amdgpu, s0ix suspend, thinkpad_acpi)
- GDM session entry for niri (via niri's xdg-desktop-portal integration)
- Flatpak runtime for Joplin isolation
- Migrates dotfile management from chezmoi to Home Manager
