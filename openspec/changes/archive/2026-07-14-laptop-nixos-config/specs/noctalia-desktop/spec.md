## ADDED Requirements

### Requirement: Noctalia v5 installed
The system SHALL install Noctalia v5 from the flake input (pinned to latest stable tag), not from nixpkgs.

#### Scenario: Noctalia package is present
- **WHEN** the system is built
- **THEN** the `noctalia` package is in the system closure from the flake input

### Requirement: Noctalia binary cache configured
The system SHALL configure the Noctalia Cachix binary cache (https://noctalia.cachix.org) to avoid building from source.

#### Scenario: Binary cache is trusted
- **WHEN** Nix builds or substitutes Noctalia
- **THEN** the noctalia.cachix.org substituter is available and trusted

### Requirement: Noctalia shell configuration
The Noctalia shell SHALL have a TOML configuration managed via Home Manager's `programs.noctalia.settings`.

#### Scenario: Noctalia config is generated
- **WHEN** Home Manager activates
- **THEN** `~/.config/noctalia/noctalia.toml` exists with the defined settings

### Requirement: Noctalia theme
Noctalia SHALL be configured with a builtin theme (e.g., Catppuccin) in dark mode.

#### Scenario: Theme is applied
- **WHEN** Noctalia starts
- **THEN** the selected builtin theme is active and visible

### Requirement: Noctalia wallpaper
Noctalia SHALL be configured with a wallpaper image, with backdrop support for niri integration.

#### Scenario: Wallpaper displays
- **WHEN** Noctalia starts
- **THEN** the configured wallpaper is displayed behind windows

### Requirement: Noctalia systemd service
Noctalia SHALL run as a systemd user service for lifecycle management and auto-restart.

#### Scenario: Systemd service is active
- **WHEN** the user logs into a niri session
- **THEN** the `noctalia` systemd user service is running
