## Purpose

This spec defines the requirements for the repository's README.md, which documents the project's purpose, architecture, and available hosts.

## Requirements

### Requirement: README covers both hosts
The README SHALL document both the T14 Gen1 AMD laptop and the Proxmox VM host as deployable targets.

#### Scenario: Reader sees both hosts
- **WHEN** someone reads the README
- **THEN** they learn the repo supports a ThinkPad T14 Gen1 AMD laptop and a Proxmox VM headless host

### Requirement: README shows shared modules architecture
The README SHALL include a directory tree or listing that shows `modules/system-core.nix` and `modules/home-core.nix` with a brief explanation of their purpose.

#### Scenario: Shared modules are documented
- **WHEN** the user reads the Architecture section
- **THEN** they see the shared modules and understand they contain packages and shell config common to all hosts

### Requirement: README has a hosts table
The README SHALL include a table or listing of all hosts with their purpose and key traits (laptop: display/compositor; VM: headless/serial).

#### Scenario: Host table is present
- **WHEN** the reader scans hosts
- **THEN** they see each host name, hardware target, and whether it includes a desktop environment
