## MODIFIED Requirements

### Requirement: Home Manager user configuration
The system SHALL use Home Manager to manage the user's home directory via a shared core module plus per-host additions.

#### Scenario: Home Manager activates
- **WHEN** `home-manager switch` runs on any host
- **THEN** the user's home directory has managed config files and packages

#### Scenario: Shared aliases present on all hosts
- **WHEN** the user opens a shell on any host
- **THEN** the shared shell aliases (eza, bat, bottom, dust, dysk) are available

### Requirement: Shell aliases
The shared Home Manager module SHALL define common shell aliases: `ls` → `eza`, `ll` → `eza -la`, `la` → `eza -a`, `cat` → `bat`, `top` → `btm`, `du` → `dust`, `df` → `dysk`.

#### Scenario: Aliases are set on all hosts
- **WHEN** the user opens a shell
- **THEN** the aliases are available and point to the correct tools

### Requirement: zoxide integration
The shared Home Manager module SHALL configure zoxide for smart directory navigation.

#### Scenario: zoxide tracks directories on all hosts
- **WHEN** the user changes directories
- **THEN** zoxide records the directory and `z <fragment>` navigates to it

### Requirement: fzf integration
The shared Home Manager module SHALL configure fzf for fuzzy completion and search.

#### Scenario: fzf works in shell on all hosts
- **WHEN** the user presses Ctrl-T or Ctrl-R
- **THEN** fzf provides fuzzy file/path/history search

### Requirement: niri config managed by Home Manager (t14-g1 only)
The niri configuration SHALL be managed declaratively via Home Manager's `programs.niri` module, only on the t14-g1 host.

#### Scenario: niri config generated on t14-g1
- **WHEN** Home Manager activates on t14-g1
- **THEN** `~/.config/niri/config.kdl` exists with the defined rules

#### Scenario: No niri config on proxmox-vm
- **WHEN** Home Manager activates on proxmox-vm
- **THEN** no niri config is generated

### Requirement: Noctalia config managed by Home Manager (t14-g1 only)
The Noctalia configuration SHALL be managed declaratively via Home Manager's `programs.noctalia` module, only on the t14-g1 host.

#### Scenario: Noctalia config generated on t14-g1
- **WHEN** Home Manager activates on t14-g1
- **THEN** `~/.config/noctalia/noctalia.toml` exists with the defined settings

#### Scenario: No Noctalia config on proxmox-vm
- **WHEN** Home Manager activates on proxmox-vm
- **THEN** no Noctalia config is generated
