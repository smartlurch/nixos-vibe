## ADDED Requirements

### Requirement: niri compositor installed
The system SHALL install niri from nixpkgs unstable as the Wayland compositor.

#### Scenario: niri package is present
- **WHEN** the system is built
- **THEN** the `niri` package is available in the system closure

### Requirement: niri GDM session
The system SHALL provide a GDM session entry for niri so it appears in the login screen.

#### Scenario: niri session available in GDM
- **WHEN** GDM displays the session list
- **THEN** a "niri" session option is present

### Requirement: niri window rules for Noctalia
The niri configuration SHALL include window rules for Noctalia surfaces (floating settings window, backdrop layer placement, notification layer rules).

#### Scenario: Noctalia windows render correctly
- **WHEN** Noctalia shell is running
- **THEN** Noctalia settings window opens floating with correct dimensions
- **THEN** Noctalia backdrop is placed within niri's backdrop layer

### Requirement: niri IPC keybinds for Noctalia
The niri configuration SHALL bind keys to launch Noctalia launcher (Mod+Space), control center (Mod+S), and settings (Mod+Comma).

#### Scenario: Noctalia launcher opens on keybind
- **WHEN** user presses Mod+Space
- **THEN** Noctalia launcher panel appears

### Requirement: niri keyboard layout
The niri configuration SHALL set the keyboard layout to the user's locale (default US English, configurable).

#### Scenario: Keyboard layout is configured
- **WHEN** niri starts
- **THEN** the configured keyboard layout is active
