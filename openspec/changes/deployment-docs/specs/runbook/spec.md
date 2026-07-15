## ADDED Requirements

### Requirement: RUNBOOK exists at repo root
The repository SHALL have a `RUNBOOK.md` file at the root with deployment procedures.

#### Scenario: RUNBOOK is present
- **WHEN** someone looks for deployment instructions
- **THEN** `RUNBOOK.md` exists with step-by-step guidance

### Requirement: RUNBOOK covers fresh NixOS install
The RUNBOOK SHALL provide steps starting from a fresh NixOS install on a T14 Gen1 AMD.

#### Scenario: Fresh install deployment works
- **WHEN** a user follows the RUNBOOK on a new NixOS install
- **THEN** they can deploy the complete configuration

### Requirement: RUNBOOK includes pre-install steps
The RUNBOOK SHALL cover: enabling flakes, installing git, cloning the repo, and running nixos-generate-config.

#### Scenario: Pre-install steps are documented
- **WHEN** the user reads the RUNBOOK
- **THEN** they find commands for system install, git clone, and hardware config generation

### Requirement: RUNBOOK includes build and switch
The RUNBOOK SHALL document running `nix flake lock` and `nixos-rebuild switch --flake .#t14-g1`.

#### Scenario: Build steps are documented
- **WHEN** the user follows the RUNBOOK
- **THEN** they find the exact commands to build and switch to the new config

### Requirement: RUNBOOK covers post-deploy verification
The RUNBOOK SHALL include verification steps: GDM session, niri launch, Noctalia launch, flatpak Joplin, package availability, suspend/hibernate.

#### Scenario: Verification steps exist
- **WHEN** the user deploys the config
- **THEN** they can verify each component works correctly

### Requirement: RUNBOOK documents Noctalia tag
The RUNBOOK SHALL note that the Noctalia flake input tag should be verified and updated to the latest stable release.

#### Scenario: Tag note is present
- **WHEN** the user prepares to deploy
- **THEN** they are reminded to check the Noctalia stable tag in flake.nix
