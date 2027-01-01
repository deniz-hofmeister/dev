# CLAUDE.md - Codebase Guidelines

## Build & Run Commands
- Build project: `nix build`
- Run project: `nix run`
- Run neovim: `nix run .#neovim`
- Run zsh shell: `nix run .#zsh`
- Format nix files: `nixfmt *.nix`
- Install shell aliases (nv, dev, cl, cld, cx, cxd, blender, kicad, steam, spotify): `./install-aliases.sh [--dry-run]`

## Code Style Guidelines

### Nix
- Use 2-space indentation
- Follow RFC Nix style for formatting
- Use `with pkgs;` for standard packages 
- Use explicit attribute sets for custom packages

### Lua
- Use 2-space indentation
- Format with stylua
- Format on save is configured via conform.nvim
- Prefer explicit imports (`local x = require("x")`)
- Group plugin configurations into logical sections
- Follow neovim lua API style guidelines

### Project Structure
- `/packages`: Contains all packages defined in the flake
- `/packages/neovim`: Neovim configuration
- `/packages/dependencies`: System dependencies
- `/packages/claude-plugin`: The `nix-dev` Claude Code plugin (LSP servers, MCP
  servers, skills under `skills/<name>/SKILL.md`)
- `/packages/codex-review`: Unsandboxed Codex (GPT-6.3 Astra, high) review and
  free-form consultation (`--ask`) script behind the plugin's `codex-review`
  skill (`nix run .#codex-review -- --help`)
- `/packages/{blender,kicad,steam,spotify}`: Standalone sub-flakes with their own
  `flake.lock`, not outputs of the root flake (`nix run path:./packages/<name>`)
- Maintain separation between plugins, config and keymaps