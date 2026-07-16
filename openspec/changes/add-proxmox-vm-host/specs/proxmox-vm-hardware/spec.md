## ADDED Requirements

### Requirement: VirtIO drivers
The system SHALL support VirtIO drivers for disk, network, and paravirtualized devices provided by the Proxmox hypervisor.

#### Scenario: VirtIO disk detected
- **WHEN** the system boots
- **THEN** the VirtIO block device driver is loaded and root filesystem is accessible

#### Scenario: VirtIO network detected
- **WHEN** the system boots
- **THEN** the VirtIO network interface is available via `virtio_net`

### Requirement: Serial console access
The system SHALL be configured with a serial console on ttyS0 for Proxmox VNC/SPICE and serial console access.

#### Scenario: Serial console is active
- **WHEN** the system boots
- **THEN** kernel messages are visible on ttyS0 and a serial login prompt is available

### Requirement: No GPU/Boot display drivers
The system SHALL NOT include GPU or display manager configuration (no amdgpu, no GDM, no X11/Wayland compositor).

#### Scenario: No display subsystem
- **WHEN** the system is built
- **THEN** no display manager or GPU driver packages are in the system closure

### Requirement: No Bluetooth
The system SHALL NOT enable Bluetooth hardware support.

#### Scenario: Bluetooth disabled
- **WHEN** the system boots
- **THEN** Bluetooth service is not running and no Bluetooth kernel modules are loaded

### Requirement: Balloon driver
The system SHALL support the VirtIO balloon driver for memory management and overcommit.

#### Scenario: Balloon driver active
- **WHEN** the system boots
- **THEN** the `virtio_balloon` kernel module is loaded

### Requirement: systemd-boot or GRUB bootloader
The system SHALL use a bootloader compatible with Proxmox VM boot (BIOS or UEFI depending on VM config).

#### Scenario: Bootloader configured
- **WHEN** the VM starts
- **THEN** the bootloader loads the NixOS kernel successfully
