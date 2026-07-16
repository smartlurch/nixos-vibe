## MODIFIED Requirements

### Requirement: NixOS flake entry point
The repository SHALL have a `flake.nix` at the root that defines all inputs (nixpkgs unstable, home-manager, noctalia) and outputs (NixOS configurations for all hosts).

#### Scenario: Flake builds for each host
- **WHEN** `nixos-rebuild build --flake .#<hostname>` is run
- **THEN** the configuration for each defined host builds without errors

### Requirement: System packages
The following packages SHALL be installed system-wide via a shared module: zed-editor, alacritty, neovim, bottom, btop, bat, dust, dysk, eza, firefox, fzf, zoxide.

#### Scenario: All system packages are available
- **WHEN** any host is built
- **THEN** each listed package is present on PATH

### Requirement: Flatpak runtime
The system SHALL enable the Flatpak daemon (`services.flatpak.enable = true`) and configure the Flathub remote via a shared module.

#### Scenario: Flatpak daemon is running
- **WHEN** the system boots
- **THEN** the flatpak systemd service is active

#### Scenario: Flathub remote is configured
- **WHEN** flatpak is enabled
- **THEN** the Flathub remote is available system-wide

### Requirement: GDM display manager
The system SHALL use GDM as the display manager on hosts with graphical desktop. This per-host config is NOT in the shared module.

#### Scenario: GDM is active on t14-g1
- **WHEN** the t14-g1 host boots
- **THEN** GDM presents the login screen with niri as a session option

#### Scenario: GDM absent on proxmox-vm
- **WHEN** the proxmox-vm host boots
- **THEN** GDM is not running

### Requirement: NetworkManager
The system SHALL enable NetworkManager via the shared module.

#### Scenario: NetworkManager is running
- **WHEN** any host boots
- **THEN** the NetworkManager systemd service is active

### Requirement: Bluetooth
The system SHALL enable Bluetooth support on hosts with Bluetooth hardware. This is a per-host concern, NOT in the shared module.

#### Scenario: Bluetooth available on t14-g1
- **WHEN** the t14-g1 host boots
- **THEN** Bluetooth hardware is detected and the Bluetooth service is active

#### Scenario: Bluetooth absent on proxmox-vm
- **WHEN** the proxmox-vm host boots
- **THEN** Bluetooth is not configured

### Requirement: UPower
The system SHALL enable UPower for battery monitoring via the shared module.

#### Scenario: UPower is running
- **WHEN** any host boots
- **THEN** the upower systemd service is active
