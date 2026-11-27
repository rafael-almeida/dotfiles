# Instructions for AI Agents Configuring Neovim

## General Guidelines

- Keep the configuration simple and easy to read. Avoid clever abstractions, unnecessary complexity, and unstable hacks.
- Use supported APIs and avoid deprecated patterns.
- Optimize the configuration for AI-assisted development rather than traditional Neovim power-user workflows. Prioritize directing agents, navigating code, reviewing changes, providing feedback, and verifying results.

## Plugin Selection

- Before adding a plugin, check whether the currently installed version of Neovim provides the required functionality. If not, check whether a newer stable release provides it and, if so, suggest upgrading. Prefer built-in capabilities and defaults when they meet the requirements.
- Add plugins only when they provide significant value. Every plugin must serve a clear, practical purpose.
- Prefer established, actively maintained plugins from reputable authors or organizations (such as folke, tpope, stevearc, nvim-lua, and nvim-treesitter).
- Weigh each dependency's security risks against its benefits. Explain material trade-offs when adding or replacing dependencies.

## Plugin Configuration

- If available, read the bundled `:help` documentation for installed plugins. Consult the official documentation for the target version when adding or upgrading plugins.
- Use documented public APIs. If a change requires an internal or undocumented API, explain why and ask for explicit approval before using it.
- Pin plugin branches or versions when necessary to ensure compatibility and reproducibility.
- Declare required plugin dependencies explicitly.
- Lazy-load plugins when it improves startup performance without compromising reliability or introducing unnecessary complexity.

## Keymaps

- Keep key mappings consistent and conflict-free.
- Give each keymap a brief but meaningful `desc` that explains the action it performs.

## Organization

- Group plugins by purpose.
- Place fundamental capabilities before optional enhancements. Fundamental capabilities are those developers use frequently and expect from a modern IDE.

## Documentation

- Write concise, natural, plain English comments.
- Describe each plugin's capabilities in a comment above its configuration. Examples of plugin capability descriptions:

```lua
-- Match the file's existing tabs or spaces and indent width instead of always using our defaults.
-- For new or empty files, nearby files help determine the project's indentation style.
```

```lua
-- Change the quotes, brackets, or tags around text, such as replacing "hello" with 'hello'.
```

```lua
-- Use external language-specific formatters straight from Neovim.
-- Those tools must be installed separately.
```

- Explain non-obvious configuration choices in comments, including why they are needed or what an unclear setting does. Examples of useful configuration comments:

```lua
python = { "ruff_organize_imports", "ruff_format" }, -- Sort imports first so formatting also covers the import edits.
go = { "goimports" }, -- Also applies gofmt, so a separate formatting step is unnecessary.
```

```lua
vim.g.undotree_WindowLayout = 4 -- Tree on the right, full-width diff below.
```

```lua
"saghen/blink.cmp", -- Load before the server capability handshake.
```

- Clearly document installation requirements for external tools.
- Always check the maintenance status of plugins when adding, updating, or modifying their configuration. If a plugin appears unmaintained, raise the concern and add a brief comment above its configuration.

## Validation

- Verify configuration changes against official documentation for the target versions of Neovim and affected plugins.
- For changes that affect functionality, launch Neovim in headless mode to verify that the configuration loads without errors.
- Run :checkhealth when adding, upgrading, or modifying plugin configurations. Resolve configuration-specific issues and report missing external tools or other external issues requiring manual intervention.
- Exercise affected functionality where practical and warranted by the complexity, risk, or potential impact of the changes.
- Avoid unnecessary or disproportionate validation efforts.
- Rerun relevant checks after resolving issues and report material unresolved issues or validation limitations.

## Git

- Obtain explicit user approval for each action before staging changes, creating commits, or pushing to a remote.
