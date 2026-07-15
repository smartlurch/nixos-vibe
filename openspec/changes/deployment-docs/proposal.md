## Why

The nix-config repository currently has no README or deployment documentation. A new user (or the owner returning after time away) needs clear instructions on how to deploy this NixOS configuration to a fresh Nix install on the T14 Gen1 target hardware.

## What Changes

- `README.md` at repo root: project overview, what this config does, directory structure, quick start
- `RUNBOOK.md` at repo root: step-by-step deployment guide from a fresh NixOS install on T14 Gen1 AMD

## Capabilities

### New Capabilities
- `readme`: Project README with overview, architecture, and quick reference
- `runbook`: Deployment runbook with step-by-step instructions from blank NixOS to working niri+Noctalia desktop

### Modified Capabilities

## Impact

- New files in repo root: README.md, RUNBOOK.md
- No changes to existing flake, modules, or configuration
