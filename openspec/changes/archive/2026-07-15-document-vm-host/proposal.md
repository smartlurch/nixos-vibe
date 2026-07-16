## Why

The README and RUNBOOK only document the T14 Gen1 AMD laptop. The Proxmox VM host (`proxmox-vm`) was added in a prior change but has no documentation at the repo root — users cannot discover it exists or learn how to deploy it without reading OpenSpec change artifacts.

## What Changes

- Update `README.md` to mention the Proxmox VM host alongside the existing laptop
- Update `RUNBOOK.md` to add a second deployment path for the Proxmox VM
- Document shared modules pattern (`modules/system-core.nix`, `modules/home-core.nix`) so users understand the architecture

## Capabilities

### New Capabilities
- `readme`: Updated README covering both T14 laptop and Proxmox VM host
- `runbook`: Updated RUNBOOK with deployment instructions for both hosts

### Modified Capabilities

None — existing specs were never synced to `openspec/specs/`.

## Impact

- `README.md` — add VM host overview alongside laptop
- `RUNBOOK.md` — add VM deployment section with VirtIO setup, serial console, and headless verification
- No code, flake, or module changes
