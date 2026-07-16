## Purpose

This spec defines the requirements for the repository's RUNBOOK.md, which provides step-by-step deployment instructions for each supported host.

## Requirements

### Requirement: RUNBOOK covers VM deployment
The RUNBOOK SHALL provide step-by-step deployment instructions for the Proxmox VM host, separate from the laptop section.

#### Scenario: VM deployment section exists
- **WHEN** someone reads the RUNBOOK
- **THEN** they find a "VM Deployment" section with steps from Proxmox VM creation through NixOS build

### Requirement: VM deployment covers VM creation
The RUNBOOK SHALL document creating a Proxmox VM with UEFI (OVMF) boot, VirtIO drives, and serial console enabled.

#### Scenario: VM creation steps documented
- **WHEN** the user reads the VM deployment section
- **THEN** they learn the VM needs OVMF/UEFI (or BIOS with GRUB fallback), VirtIO disk/network, and serial console for headless access

### Requirement: VM deployment covers NixOS install
The RUNBOOK SHALL document the NixOS install steps on the VM: booting the ISO, partitioning, enabling flakes, cloning the repo, and building.

#### Scenario: NixOS install on VM documented
- **WHEN** the user follows the VM deployment section
- **THEN** they find commands for: booting the minimal ISO, `nixos-generate-config`, `nix flake lock`, and `nixos-rebuild switch --flake .#proxmox-vm`

### Requirement: VM deployment covers headless verification
The RUNBOOK SHALL include verification steps specific to a headless VM (serial console login, no display errors, packages present).

#### Scenario: Headless verification documented
- **WHEN** the user deploys the VM
- **THEN** they can verify the VM is headless (no GDM/niri processes) and has expected packages and services

### Requirement: RUNBOOK notes UEFI/BIOS choice
The RUNBOOK SHALL document that the VM bootloader depends on the Proxmox VM config: systemd-boot for UEFI (OVMF), GRUB for BIOS.

#### Scenario: Bootloader choice documented
- **WHEN** the user sets up the VM
- **THEN** they see how to choose systemd-boot (UEFI) or GRUB (BIOS) based on their Proxmox VM configuration
