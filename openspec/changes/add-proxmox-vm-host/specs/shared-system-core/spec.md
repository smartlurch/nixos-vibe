## ADDED Requirements

### Requirement: Shared system module exists
A shared NixOS module SHALL be created at `modules/system-core.nix` (or equivalent path) containing system packages and services common across all hosts.

#### Scenario: Shared module importable
- **WHEN** a host config imports the shared module
- **THEN** the common packages and services are available without redefinition

### Requirement: Shared system packages
The shared module SHALL define the following system-wide packages: zed-editor, alacritty, neovim, bottom, btop, bat, dust, dysk, eza, firefox, fzf, zoxide.

#### Scenario: Common packages installed
- **WHEN** any host imports the shared module
- **THEN** each listed package is present on PATH

### Requirement: Shared system services
The shared module SHALL enable the following services common to all hosts: NetworkManager, UPower, fstrim, flatpak (with Flathub remote).

#### Scenario: NetworkManager enabled
- **WHEN** the system boots
- **THEN** the NetworkManager service is active

#### Scenario: UPower enabled
- **WHEN** the system boots
- **THEN** the UPower service is active

#### Scenario: fstrim enabled
- **WHEN** the system boots
- **THEN** the fstrim timer is active

#### Scenario: Flatpak available
- **WHEN** the system boots
- **THEN** the flatpak daemon is running and Flathub remote is configured

### Requirement: GDM and display-manager services NOT in shared module
The shared module SHALL NOT include GDM, display managers, or compositor configuration. These remain per-host.

#### Scenario: No display services
- **WHEN** a headless host imports the shared module
- **THEN** no display manager or Wayland compositor is started
