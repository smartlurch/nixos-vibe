## ADDED Requirements

### Requirement: README exists at repo root
The repository SHALL have a `README.md` file at the root explaining the project.

#### Scenario: README is present
- **WHEN** someone visits the repository
- **THEN** `README.md` exists with a project overview

### Requirement: README covers project purpose
The README SHALL describe what this NixOS configuration does and which hardware it targets.

#### Scenario: Reader understands the project
- **WHEN** a new user reads the README
- **THEN** they learn this is a NixOS config for T14 Gen1 AMD with niri + Noctalia

### Requirement: README shows directory structure
The README SHALL include a directory tree or listing of the key files and directories.

#### Scenario: Directory structure is visible
- **WHEN** the user reads the README
- **THEN** they see the flake layout, host config, and home-manager structure

### Requirement: README lists required apps
The README SHALL list the major software included: niri, Noctalia, Zed, Alacritty, Neovim, Firefox, and CLI tools.

#### Scenario: App list is present
- **WHEN** the user reads the README
- **THEN** the README lists the main packages and their purpose

### Requirement: README references the runbook
The README SHALL link to or reference `RUNBOOK.md` for deployment instructions.

#### Scenario: Runbook link present
- **WHEN** the user reads the README
- **THEN** they are directed to RUNBOOK.md for deployment steps
