## ADDED Requirements

### Requirement: Home Manager user configuration
The system SHALL use Home Manager to manage the user's home directory, replacing chezmoi.

#### Scenario: Home Manager activates
- **WHEN** `home-manager switch` runs
- **THEN** the user's home directory has managed config files and packages

### Requirement: Shell aliases
The Home Manager configuration SHALL define shell aliases for common tools:
- `ls` → `eza`
- `cat` → `bat`
- `top` → `btm` (bottom)
- `du` → `dust`
- `df` → `dysk`
- `fzf` → fzf (with Ctrl-R / Ctrl-T integration)
- `cd` → integrated with zoxide (`z` / `zi`)

#### Scenario: Aliases are set
- **WHEN** the user opens a shell
- **THEN** the aliases are available and point to the correct tools

### Requirement: zoxide integration
The shell SHALL be configured with zoxide for smart directory navigation.

#### Scenario: zoxide tracks directories
- **WHEN** the user changes directories
- **THEN** zoxide records the directory and `z <fragment>` navigates to it

### Requirement: fzf integration
The shell SHALL be configured with fzf for fuzzy completion and search.

#### Scenario: fzf works in shell
- **WHEN** the user presses Ctrl-T or Ctrl-R
- **THEN** fzf provides fuzzy file/path/history search

### Requirement: Home packages
The following packages SHALL be available via Home Manager (user-level) rather than system-wide: None (all packages installed system-wide per nixos-system-core spec).

#### Scenario: - (packages are system-level)
- **WHEN** - 
- **THEN** - 

### Requirement: niri config managed by Home Manager
The niri configuration (KDL format) SHALL be managed declaratively via Home Manager's `programs.niri` module.

#### Scenario: niri config is generated
- **WHEN** Home Manager activates
- **THEN** `~/.config/niri/config.kdl` exists with the defined rules

### Requirement: Noctalia config managed by Home Manager
The Noctalia shell configuration (TOML format) SHALL be managed declaratively via Home Manager's `programs.noctalia` module.

#### Scenario: Noctalia config is generated
- **WHEN** Home Manager activates
- **THEN** `~/.config/noctalia/noctalia.toml` exists with the defined settings
