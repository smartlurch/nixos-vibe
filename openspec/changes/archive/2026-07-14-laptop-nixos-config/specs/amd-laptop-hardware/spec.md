## ADDED Requirements

### Requirement: AMD GPU support
The system SHALL enable AMDGPU kernel drivers and configure appropriate graphics for the T14 Gen1's integrated Radeon graphics (Ryzen 4750U).

#### Scenario: AMD GPU driver loads
- **WHEN** the system boots
- **THEN** the `amdgpu` kernel module is loaded and XDG desktop portal is functional

### Requirement: TrackPoint support
The system SHALL enable the ThinkPad TrackPoint pointing stick with configurable speed and sensitivity.

#### Scenario: TrackPoint is active
- **WHEN** the system is running
- **THEN** the TrackPoint input device is available and responds to input

### Requirement: Suspend and hibernate
The system SHALL support both suspend-to-RAM (deep sleep) and hibernate (suspend-to-disk). The default suspend mode SHOULD be deep sleep (S3) rather than s2idle.

#### Scenario: Deep sleep suspend works
- **WHEN** the user closes the lid or triggers suspend
- **THEN** the system enters deep sleep and wakes on lid open or keypress

#### Scenario: Hibernate works
- **WHEN** the user triggers hibernate
- **THEN** the system saves state to the swap device and powers off, restoring state on next boot

### Requirement: power-profiles-daemon
The system SHALL enable `power-profiles-daemon` for CPU/GPU power management, as required by Noctalia's battery service feature.

#### Scenario: Power profiles service is running
- **WHEN** the system boots
- **THEN** the `power-profiles-daemon` systemd service is active

### Requirement: T14 Gen1 firmware quirks
The system SHALL apply any known kernel parameters or firmware quirks specific to the ThinkPad T14 Gen1 AMD.

#### Scenario: Firmware quirks applied
- **WHEN** the kernel boots
- **THEN** T14 Gen1-specific kernel parameters are present in `/proc/cmdline`
