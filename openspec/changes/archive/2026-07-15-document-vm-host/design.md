## Context

The repository currently documents only the T14 Gen1 AMD laptop in README.md and RUNBOOK.md. A Proxmox VM host (`proxmox-vm`) was added via shared modules (`modules/system-core.nix`, `modules/home-core.nix`) but has no root-level documentation. Users must discover it through OpenSpec change artifacts or by exploring the flake.

The existing README covers project overview, architecture, and software list for the laptop. The RUNBOOK covers deployment from a fresh NixOS install. Both need to be extended to include the VM host without duplicating shared content.

## Goals / Non-Goals

**Goals:**
- README mentions both T14 laptop and Proxmox VM as deployable hosts
- README explains the shared modules architecture (system-core, home-core)
- RUNBOOK adds a VM deployment section alongside the existing laptop section
- VM deployment covers: VirtIO drivers, serial console, UEFI/BIOS boot choice, headless verification
- All changes are additive — laptop docs remain intact

**Non-Goals:**
- Rewriting existing laptop documentation
- Adding deployment automation or scripts
- Changing flake.nix, host configs, or modules

## Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| README structure | Add VM host as a second subsection under Architecture | Keeps both hosts visible without restructuring; laptop info stays unchanged |
| RUNBOOK structure | Add "VM Deployment" as a new top-level section after existing "Post-Deploy Verification" | VM deployment is a separate path from laptop; shared prerequisites section can be referenced |
| Shared modules in README | Add brief explanation under Architecture | Users need to understand the module extraction pattern to navigate the repo |
| VM not in "What's Included" | Omit from app list | VM is headless — niri/Noctalia/GDM don't apply; system packages are shared via modules |

## Risks / Trade-offs

| Risk | Mitigation |
|------|------------|
| VM deployment steps become stale | Keep VM section focused on the deploy flow, not package versions |
| VM hostname may differ in practice | Document that hostname is `proxmox-vm` but user can customize at deploy time |
| UEFI vs BIOS confusion for VM | Document both paths and how to choose based on Proxmox VM config |
