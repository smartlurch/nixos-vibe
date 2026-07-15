## ADDED Requirements

### Requirement: NixOS flake entry point
The repository SHALL have a `flake.nix` at the root that defines all inputs (nixpkgs unstable, home-manager, noctalia) and outputs (NixOS configuration, Home Manager configuration).

#### Scenario: Flake builds successfully
- **WHEN** `nixos-rebuild build --flake .#t14-g1` is run
- **THEN** the configuration builds without errors

### Requirement: System packages
The following packages SHALL be installed system-wide: zed-editor, alacritty, neovim, bottom, btop, bat, dust, dysk, eza, firefox, fzf, zoxide.

#### Scenario: All system packages are available
- **WHEN** the system is built
- **THEN** each listed package is present on PATH

### Requirement: Flatpak runtime
The system SHALL enable the Flatpak daemon (`services.flatpak.enable = true`) and configure the Flathub remote.

#### Scenario: Flatpak daemon is running
- **WHEN** the system boots
- **THEN** the flatpak systemd service is active

#### Scenario: Flathub remote is configured
- **WHEN** flatpak is enabled
- **THEN** the Flathub remote is available system-wide

### Requirement: GDM display manager
The system SHALL use GDM as the display manager, auto-selecting the niri session.

#### Scenario: GDM is the display manager
- **WHEN** the system boots
- **THEN** GDM presents the login screen with niri as a session option

### Requirement: NetworkManager
The system SHALL enable NetworkManager (required by Noctalia for network services).

#### Scenario: NetworkManager is running
- **WHEN** the system boots
- **THEN** the NetworkManager systemd service is active

### Requirement: Bluetooth
The system SHALL enable Bluetooth support (required by Noctalia for Bluetooth service).

#### Scenario: Bluetooth is available
- **WHEN** the system boots
- **THEN** Bluetooth hardware is detected and the Bluetooth service is active

### Requirement: UPower
The system SHALL enable UPower for battery monitoring (required by Noctalia for battery service).

#### Scenario: UPower is running
- **WHEN** the system boots
- **THEN** the upower systemd service is active
