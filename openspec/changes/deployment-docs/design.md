## Context

The nix-config repository has been set up with a flake, host configuration for T14 Gen1 AMD, and home-manager user config. The project currently lacks any documentation — no README and no instructions for deploying to a fresh NixOS install. The deploy target is a ThinkPad T14 Gen1 AMD with NixOS installed from the ISO.

## Goals / Non-Goals

**Goals:**
- README.md explaining what this repo is, its architecture, and how to navigate it
- RUNBOOK.md with step-by-step deployment instructions from fresh NixOS install
- Instructions cover: initial install, cloning, hardware config generation, flake lock, build, first-boot tweaks

**Non-Goals:**
- Documenting every NixOS option or module in detail
- General NixOS tutorials
- Automated deployment scripts

## Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| Separate README + RUNBOOK | Two files, not one | README is for orientation, RUNBOOK is procedural. Keeps each focused. |
| README format | Brief, directory tree, quick links | Lets someone understand the project in 30 seconds |
| RUNBOOK format | Numbered steps with commands | Fresh install means no assumptions about prior knowledge of the setup |
| Noctalia tag note | Document that user must check latest stable tag | v5 is beta — stable tag may change; don't hardcode in docs what will rot |
| Flake lock note | Document as a required step | Fresh clone won't have flake.lock committed |

## Risks / Trade-offs

| Risk | Mitigation |
|------|------------|
| Steps go out of date as config changes | Keep RUNBOOK focused on the deploy flow, not content details |
| Noctalia tag reference in runbook | Note that user should verify latest stable tag before deploying |
| hardware.nix from nixos-generate-config may differ from template | Document expected differences and manual review step |
