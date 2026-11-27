# Instructions for AI Agents Configuring Kitty

## General Guidelines

- Keep the configuration simple and easy to read. Avoid clever abstractions, unnecessary complexity, and unstable hacks.
- Use supported configuration options and avoid deprecated features.
- Optimize the configuration for AI-assisted development. Prioritize running agents, managing terminal sessions, reviewing output, providing feedback, and verifying results.

## Feature Selection

- Before introducing an external tool or custom script, check whether the currently installed version of Kitty provides the required functionality. If not, check whether a newer stable release provides it and, if so, suggest upgrading.
- Prefer built-in capabilities, kittens, and defaults when they meet the requirements.
- Introduce external dependencies only when they provide significant value. Every dependency must serve a clear, practical purpose.
- Prefer established, actively maintained tools from reputable authors or organizations.
- Weigh each dependency's security risks against its benefits. Explain material trade-offs when adding or replacing dependencies.

## Configuration

- Consult the official documentation for the target version of Kitty when adding or modifying configuration options.
- Prefer native configuration options and actions over custom scripts.
- Preserve compatibility with shells, terminal applications, and development tools.
- Consider the security implications of remote control, clipboard access, and command execution.

## Keymaps

- Keep key mappings consistent and conflict-free.
- Avoid intercepting shortcuts commonly used by shells and terminal applications unless intentional.
- Prefer built-in Kitty actions over mappings that invoke external commands.
- Give each custom keymap a brief but meaningful comment that explains the action it performs.

## Organization

- Group configuration options by purpose.
- Place fundamental capabilities before optional enhancements. Fundamental capabilities are those developers use frequently and expect from a modern terminal emulator.
- Split configuration into separate files only when doing so meaningfully improves readability or maintainability.

## Documentation

- Write concise, natural, plain English comments.
- Explain non-obvious configuration choices in comments, including why they are needed or what an unclear setting does. Examples of useful configuration comments:

```conf
# Open new tabs in the current working directory.
map kitty_mod+t new_tab_with_cwd
```

```conf
# Keep the tab bar hidden when only one tab is open.
tab_bar_min_tabs 2
```

```conf
# Allow remote control through a Unix socket without accepting commands through terminal escape sequences.
allow_remote_control socket-only
```

- Clearly document installation requirements for external tools, fonts, and other dependencies.
- Always check the maintenance status of external tools and third-party kittens when adding, updating, or modifying their configuration. If a dependency appears unmaintained, raise the concern and add a brief comment above its configuration.

## Validation

- Verify configuration changes against official documentation for the target version of Kitty.
- Use Kitty's built-in configuration debugger or launch a separate instance when practical and warranted by the complexity, risk, or potential impact of the changes.
- Exercise affected functionality where practical without disrupting existing terminal sessions.
- Avoid unnecessary or disproportionate validation efforts.
- Resolve configuration-specific issues and report material unresolved issues, validation limitations, and external issues requiring manual intervention.

## Git

- Obtain explicit user approval for each action before staging changes, creating commits, or pushing to a remote.
