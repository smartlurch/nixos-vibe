## ADDED Requirements

### Requirement: Shared Home Manager module exists
A shared Home Manager module SHALL be created at `modules/home-core.nix` (or equivalent path) containing user environment configuration common across all hosts.

#### Scenario: Shared HM module importable
- **WHEN** a host's Home Manager config imports the shared module
- **THEN** the common shell aliases and tool integrations are available

### Requirement: Shared shell aliases
The shared module SHALL define the following shell aliases: `ls` → eza, `ll` → `eza -la`, `la` → `eza -a`, `cat` → bat, `top` → btm, `du` → dust, `df` → dysk.

#### Scenario: Aliases available
- **WHEN** the user opens a shell on any host
- **THEN** each alias resolves to the correct tool

### Requirement: Shared zoxide integration
The shared module SHALL enable zoxide with shell integration.

#### Scenario: zoxide active
- **WHEN** the user changes directories
- **THEN** zoxide records history and `z <fragment>` navigates correctly

### Requirement: Shared fzf integration
The shared module SHALL enable fzf with Ctrl-R and Ctrl-T shell bindings.

#### Scenario: fzf works
- **WHEN** the user presses Ctrl-T or Ctrl-R
- **THEN** fzf provides fuzzy search and completion

### Requirement: niri and Noctalia NOT in shared module
The shared module SHALL NOT include niri or Noctalia configuration. These remain per-host in the laptop config.

#### Scenario: No compositor config in shared module
- **WHEN** a headless host's Home Manager activates
- **THEN** no niri or Noctalia services or configs are generated
